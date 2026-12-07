Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687294;
	b=NPjeza8wK5ydeEBoPbdvr4wFHo4z2On5PAJTJMsyMh0+nhlefM/91kU5jMOxya+4zSDM
	 GDII/vMMNJcwrOCfoXOgz6L7YfpWDfu0tdPG8m8ma+VPi9DD6hate9EYKkhIXpNyM4pyQ
	 vqxh29xuXhIhlVOvpKTvnAp0lL9JrQwU3tLVVviN/d/C8BAmxVGA6YwSSCC3SLq426sh7
	 fmlleJ/EEaGEJK9wFaL4AyjrZvxd91KyWQ3uFDcADiAl3i/Yj7m/31R0FNhmpCyyKpubX
	 e77uVny9OYnZID8IKPYIbxyF5XQBUDjH7aYdHmZikK+M8oZuQEnKPUgi/aRIzFNcIKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=oJbMDqjAejuIFp1+M3NNu7qk8h/Zidji2DeDy9BoC5I=;
	b=cF/JSk79rEhcZZ6EUi3VXbumLLyPrqji7XUOaefAu3TQfzdD/HpmNUJoS+H+TyfgyfAG
	 6g3Plf88TBDQWfD31BjzRcApXVDJcaGsdUCEGgo76oi+/E+PmRZTt3gwpx/BdUkOMAozq
	 OmHxlg/l2wb1ZqkFsAUJc3hibrCioHI8sBo7PG2n6uleJzTQlE1iPqSWCEhkKTYKDbA2d
	 lDIE7v8r9Bycr4vUhw1NY7h1BofGanK3ac9O4NNXDvdf7aFBEer4ln/obErbP1ar7OGo+
	 k/lkMQzuzYkS/TWbz9+ALAA5iQj5enUvy/OQQ7fZS4ghBtQcJ0+Uc7jFXqJQbLa3OXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9cfOfem;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB3F606A335
	for <linux-kernel-mentees@lists.linux.dev>; Mon,  7 Dec 2026 23:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FB3F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9cfOfem
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3874cf7625cso4952524eec.0
        for <linux-kernel-mentees@lists.linux.dev>; Mon, 07 Dec 2026 15:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687293; x=1797292093; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oJbMDqjAejuIFp1+M3NNu7qk8h/Zidji2DeDy9BoC5I=;
        b=K9cfOfemLdapaofo/MJI3U8NUBlsxbc7WBZd1CWjH1g9p2N1rkxfDn6jzSf1htRytf
         qxzvwFP9jWHWC2yuURwqqn912MzUF3DBCXTS3Vuj0HyMWz3go5XvJi0lR+hU3YUL8+H6
         sxwQPq4VTfB8oaWe1uMC56EfmN0Wnqma5THLRO7BvKPuamr23juOb53xPpgL6v+aClgf
         3JlB2v7WAkmcaI9GmpM5EMK7CISyviDr/er6wiMRZwp0Aq/U0NUSvSQ+90DKw5DO/tZs
         ueYDz9Lx1UiWVH1pfd4YCCA6FQ+NvsEc8CHTrDDacogI+IZ4SLhNiK4s6A2KDofbeT+o
         IL3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687293; x=1797292093;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oJbMDqjAejuIFp1+M3NNu7qk8h/Zidji2DeDy9BoC5I=;
        b=2xe8Wu5sst8Ij+oEBjgyx0DPDdDnb0LWyk+Ya34LxCC5h9TiU8j/KyGqaOZuO12DMK
         K2StHa6carUxBu7KBB9WLJ7H9FP0cM518ANVEMj9Is5aRKzKBtPGHu1CO20lGf3hEXiP
         3r5LpbFB28G7KO/3rirupGG+WJz4fx49RwYcF9CV6NBs2td4tGocuEJn7GS2GKrlD5ui
         EDJMZpYJyczV3bS1NFUvyRQ9wWZWn5b4+s9aD3LC80A2DUBHtddiP6iEifbVzIILNeIq
         vVkFNuLgemfVIbQz3v518R67YZluDtROeHgA63LoKzqToUCj/BcPGVcGVp+4Wf5shl0l
         n3iw==
X-Forwarded-Encrypted: i=1; AL+hErGfUmq+WSjTnx2BEtSnkuDPzlFarp3jMNBbBGa/3FnteFOgi1j7bHReuDeTaIg5tIiPX9wnaxiZ6gbnBX+7c1VnNoqr4g==@lists.linux.dev
X-Gm-Message-State: AB4q+uHzXpUu8jnXEsIi9HDGSQ/hoxESoqbu3A7pH62QCvG2Co0thbwd
	L5jHZmPVTNTAnAc3UeIWPAS4Tr30EsuYbMstq9gBufmhxlbeYOGNEJ61
X-Gm-Gg: AZFdTZcrQTML9QfmQpUbbY1E2PJzMcNQ02Mq+higA/oWPk7b6PEOfvBEJzXopImHTr9
	6u/fe4Gp+xfU7wE2ZbW3DJ7VMvQBL7Hh+bV3t4GvGUEiUHrrTMNN9T9wf5NQtLpS3imUhhfGDKo
	PCvdlXsWLlalBV/3AAsaLng457OegtU2qWfJELexU4yMiCCxS2EtI9B9l77jYCM5PJlu5RtaNgF
	mXpDd9dmIcV5jhd6z2MdVN7Wd0Q9g+9lxp81tCH1KPnTFm3GGvNSQFf6UE1HACZNfUQalphUFpo
	L/mtqnrYWwqVZ9aeBdrpFx9KmvdfKrZlOSV4wkX+x3lpczjE40XdnjIQepQ0A4QBVh61gVAYUnM
	nxxKKxFpxJDFdkJ4zS/YP/YuOyxyVWY4LggMUgxrtmDL6Jz3zFm8moC7M+RjaPg527p26xct/ND
	Pb5NiIq4VwYHSNDlX8sKDJJZGUScWjvUjteaunuCLOJTPxyoNKGYfvO9XqDGciymec4Ptnd2S5s
	45pCsak/zQ8K522llt0Bo1fwWXdQ1TlhFzWAxloJUl8osTCSSHNaz31MFXub3QXcSBbEw8HpQ76
	f+M1ZDr7t1AaH36di4418qhDI3cROCteSJ6rPCgfoT8mMbAC9B0IpTupCqUZrBLXHfvL/B1JM/6
	lsEA2qa9P9EDBWWKHS3VrQpQ1CWa/llTvVMmfqefn0aIjZKV2Q6ZU+RaQmDE=
X-Received: by 2002:a05:693c:2183:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-38752186620mr12992869eec.22.1796687293282;
        Mon, 07 Dec 2026 15:48:13 -0800 (PST)
Received: from ?IPV6:2804:14d:4c64:82a2:c2c9:ec64:5c15:14e0? ([2804:14d:4c64:82a2:c2c9:ec64:5c15:14e0])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5626sm41278537eec.17.2026.12.07.15.48.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 15:48:12 -0800 (PST)
Message-ID: <aa66ac2a-e51a-45eb-92a7-ec914eccb0c3@gmail.com>
Date: Mon, 7 Dec 2026 20:48:07 -0300
X-Mailing-List: linux-kernel-mentees@lists.linux.dev
List-Id: <linux-kernel-mentees.lists.linux.dev>
List-Post: <mailto:linux-kernel-mentees@lists.linux.dev>
List-Help: <mailto:linux-kernel-mentees+help@lists.linux.dev>
List-Subscribe: <mailto:linux-kernel-mentees+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-kernel-mentees+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-kernel-mentees+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/3] staging: media: atomisp: use kvmalloc_objs() and
 drop redundant OOM messages
To: Feng Ning <feng@innora.ai>, andy@kernel.org, hansg@kernel.org,
 mchehab@kernel.org, sakari.ailus@linux.intel.com, gregkh@linuxfoundation.org
Cc: ~lkcamp/patches@lists.sr.ht, linux-kernel-mentees@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
 linux-staging@lists.linux.dev
References: <20260714225235.47134-1-rodrigo.gobbi.7@gmail.com>
 <a848c700-f1b4-4975-8c80-27b8c81160ec@gmail.com>
 <fFOS6YphXT9R2XDv53HTfEYV5vtnDpJcxclUqfj6zTAiE3lzliiJwFvLcdzqa8Fa0hkkyo_lQPZ3Rig_d1bBLIaIXoDYI5glhBs15cjjZ_E=@innora.ai>
Content-Language: en-US
From: Rodrigo Gobbi <rodrigo.gobbi.7@gmail.com>
In-Reply-To: <fFOS6YphXT9R2XDv53HTfEYV5vtnDpJcxclUqfj6zTAiE3lzliiJwFvLcdzqa8Fa0hkkyo_lQPZ3Rig_d1bBLIaIXoDYI5glhBs15cjjZ_E=@innora.ai>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/20/26 22:17, Feng Ning wrote:
> Hi Rodrigo,
> 
> As co-author of 2 of the 3 patches in this v4 series, I'd like to add my
> support to your ping.
> 
> The series is still marked "New" on patchwork and does not appear to have
> been picked up or delegated yet.  Since d178c7ca8fef has already been
> merged, the remaining changes are small cleanups on top of it.
> 
> If it helps, I'm happy to help rebase onto the current media tree or
> prepare a v5, subject to your preference as the series owner.
> 
> Thanks for taking a look when time permits.
> 
> Best regards,
> Feng Ning

Hi Feng,

Thanks for the support on the ping.

Please go ahead with the rebase onto the current media tree and the
v5, if one is needed. I'm fine with you taking the series from here,
as I'm short on time at the moment.

Thanks,
Rodrigo
