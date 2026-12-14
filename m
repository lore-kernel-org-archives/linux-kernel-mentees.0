Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797241473;
	b=OPwiIm0g1nddRpxSFVTPaL9b/enpVnccPt+hKM3Su1dw7trlZxzaEQUXt6cKmaTk5hrt
	 SSHFCwbr2Rme48+irbfVqiw0Itc6h7xVCCx2PaCvBC0w3MXM2KCSfSt1/5B0WFPfT4RbV
	 VAYohrr7EpBKxCY7N9Wwb9UGO0v4U4l7RK/Y/RYTf0G7cHzgfDrJhsmXa4MegxBNic6Re
	 c3x4UyN6WE5HumxQiYfVPSCgmMw5HN6DbnSOWtPPQ+ZH8mIRBK1s+IXUKvNJpiid51boo
	 AT90tPfQuFHxNLqMHf1tGZ9DSCB1GPZ71yQq/vtqqNZhXCTi0/YBwz/sVYYTaJCILUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AszFnPGnV26Tr0HVo8JwDGXCagm9uqbH1UVrK1a7csI=;
	b=WVTu1/g9sUYNdIcD+MxrHukL2tQG/7G4iFl+s/POxWZkNkqn3SfBGMN6QeWcqjEThIez
	 dJpq9ad3vkyYeBKvxpnxgouiqZoVZC1LjFvZNpfhiCyw+tIluYkOFaz0+EXhD48b/FRHb
	 mHwndM0qfFC6OS9DelTwTaq30UR0L3C5M1fFGMw+8DKB59hCtfq59rcjzcqMWcS+/vCby
	 lBX3/zkAoEojOj7Kv4KNmq47NH9LAMgLfFMMoy8014486GDoalK/CCMtaHulg7Lfk5QaO
	 W3GEYHBbz3kowvMAMTDRL13V1Eq8fu8hlm30gqpIdmJEt079spxesHzS8le0O7+le9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CHLnjuyc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E79606A327
	for <linux-kernel-mentees@lists.linux.dev>; Mon, 14 Dec 2026 09:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97E79606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CHLnjuyc
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-57ed36fe639so1584041b6e.2
        for <linux-kernel-mentees@lists.linux.dev>; Mon, 14 Dec 2026 01:44:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797241471; cv=none;
        d=google.com; s=arc-20260327;
        b=Mpa0MinKaSmaluGaM7lcz25Ceat8xR0tDCQet5ZGP5DBD8tMkXl7bZU5wu2mfpWHeS
         CfRS+jluy6fBZUuI+59U7oMVelzgWl0tQYM2h6NYaULTwjRVdVPTrwMDb/fqKQQKH/bE
         a6+TCfmfigos+pw2DlZTksTq7xs6Sw81cIowY0o3TVPbkwD5UQLt4OQxFtYlreVvNkeH
         54DS+fxTsroiRPboThJjE80KLuFS4cWp5s7ugEu60z6NXm0pdWyKQT1Q5OBsLsJWBIDV
         SV24T2UOOMZ3Bb6ra4y23WDXr8LX6PWpq4Jnmd8u6rYn0jmYwl8uH6X7z4uEgCtZ4erh
         9Rmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AszFnPGnV26Tr0HVo8JwDGXCagm9uqbH1UVrK1a7csI=;
        fh=DCE59FHz86Mi+15AdwYhwb6K70IWEPbUHL05Hgigl1M=;
        b=FAWb+1EIOw5F2F/zqjHYdDGt8sAVgQ3E+jh1/rnI1Gtc5xvdIAnxn1UPYhxNLdc5mN
         PSUoXkkAjTCHDLubwvGu+Z0wLJ8klW3oENC1Rw4lt7Gi6brBUKwEcDajNWDN11uL2wzv
         5AszzbZAe+Ubx3vmNVf+x2OWpp1gnfJhDdxSEHUsMvlPfo4risBDrClaLQXceh4QWUUC
         +OsuXAS/Owla5he0xa0vAbgM6kLxVw5YDnVNzENBSiYgOXwED0jw1lEXd+M9oIsgsXTs
         qNFV3BiU1L1qz8qTwqiQ12mnJJT1eHmA6cLfboVs7SuPqhQ0i3+KyJ/CAgQhb2qQjIPQ
         dU0A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797241471; x=1797846271; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AszFnPGnV26Tr0HVo8JwDGXCagm9uqbH1UVrK1a7csI=;
        b=CHLnjuyc4M0WYcVUW84xljeq7ShCjKIhYQpIBKGWwP61GGgbFQBXGIFitz1nWUOeMu
         60afmYIlLZsCdu8LzZwttqw5yOgTSaVPldI/BpWttH5n0LI6rJfSOacXSQa/7BRFXGbp
         0Z29pW3iLuGMllktpxiWKOfVoC5AL8ALZRT5WKvIPFR5QDAK0dAVMI+dhSc4zt145MPh
         BNQn/lI1lAZcqKA96GD/8He3KGSRU5PNHwLazC5pTIM9aJ9Ux2aDA2vuY08hbpa4C2XW
         SvUlozVCbz2YchEtGPLAmTt7AZ+s1bLKXlJtD0gah6IN4qySnD2QhAZ93WLvwpk+0vFD
         sxxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241471; x=1797846271;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AszFnPGnV26Tr0HVo8JwDGXCagm9uqbH1UVrK1a7csI=;
        b=UFNKWWGQMpOSjtSwqkFbnrzffGaesCUBm81d+WqwQPsJij4buDosMJVUwDKnAj5exr
         MSDQw3HHBqRvx9MHNo5ROY4tpZvNHgVtTbtuxIMLLaKuPbDfAPOYwXMkpg18qhYSRKEK
         09sZGyYXIFOcgZOLk8/XMAwHUDzu04564kos2GpQ7GdFAQT+dUF1YUaC10eUWANRBZaP
         5IfcMKINy+Mu7IFhRQ/NDfSHZO7oRIs/rvVGeupgj1QyFg5yWlvQNUGP1JJ2DbKlfcCM
         cK4RNbvfYCtIbGiw2/UWMn+MOpQRHsclP52KNo10NkNae5mhkJ0x76xrhLUISZkS46WD
         X1GA==
X-Forwarded-Encrypted: i=1; AL+hErEsicEQ+po1Ellp4IzgyGnlA2gIISWrt2xfrQhD0Xsb1YdLdKaF0/SbblKpvPPjQNi79O+Qt68xRI8Z9+ag430/1IBaVA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8NAB30sz0LxDVnBJ2iAAQMFufU1zKv69X8vSnBo8c02fa+00cm
	gLTlO47nP156/aMorZFbofFtIIvustZxuIWJHyLGmxJbNgNoMAs4EAfZzAk9bCSzYOX18GXt3x5
	9u4q9LCD6vihqZx52w9n99DNi+yfwOG0=
X-Gm-Gg: AZFdTZc0IA5LuA0c4f6TbI7juoHDiMPh6u36OyhFsSlOltDH5P4PmniVKgMtBneWUsi
	YC4J7LcOpvCTi2YQZlG1NPrn/YoGWr3nM/KtBkBis0EI0uNt4PYVooKd7Z5ueAwcH6ThKgFVDJX
	/5fiIVozyPPHQ8IeR/46+LTJSqLJFKNt5yKok+pJ0pviSeoldGd48x8T95FpLz+hl0g4J5XtmQU
	FkXScI8bHHVQt8euAdryq9mUg4R3HqDPRsf9oUQ5SH6WQY+QnsxFnnwE3CV/dS5Gj0y0P83yOfT
	WDZhBm+ySJDu+pwgX5LQxING048r+Od9wSnS/D3aygqoBCcm+Rcu+7EOA354sCE1f52N0324srw
	SH141awcB2tGQjHUYb5YoxWi1qnK04u8uVBaUBVCdBMWuyX9TnbyDs7nAucZmlzlWj2eHkc/pWR
	yC+Wobs6GlZIt8SRl3j7O1Is8b2Wn3pxWGSEG3yq1UGh9xQHZECENKTF6Eiz5hmC9qLwnnBJWWj
	zk=
X-Received: by 2002:a05:6808:1925:b0:4fb:ac9b:b06a with SMTP id
 5614622812f47-57fe9b94498mr8315107b6e.48.1797241471535; Mon, 14 Dec 2026
 01:44:31 -0800 (PST)
X-Mailing-List: linux-kernel-mentees@lists.linux.dev
List-Id: <linux-kernel-mentees.lists.linux.dev>
List-Post: <mailto:linux-kernel-mentees@lists.linux.dev>
List-Help: <mailto:linux-kernel-mentees+help@lists.linux.dev>
List-Subscribe: <mailto:linux-kernel-mentees+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-kernel-mentees+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-kernel-mentees+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214091815.82054-1-megia.oscar@gmail.com>
In-Reply-To: <20261214091815.82054-1-megia.oscar@gmail.com>
From: David Kahurani <k.kahurani@gmail.com>
Date: Mon, 14 Dec 2026 12:44:18 +0300
X-Gm-Features: Aa3M54qq_-TnsHEHOv_8b3LeqNnogmgbZyZQ2psr_4SQl5oNVKTbSSIGVXAfsSQ
Message-ID: <CAAZOf256kRhMkMBGcaz+MM7FQEZDaBAW9VHMHrDoAcTNTJBkHg@mail.gmail.com>
Subject: Re: [PATCH] drm qxl increase qdev->release_count is missing
To: =?UTF-8?B?w5NzY2FyIE1lZ8OtYSBMw7NwZXo=?= <megia.oscar@gmail.com>
Cc: Dave Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, 
	virtualization@lists.linux.dev, spice-devel@lists.freedesktop.org, 
	linux-kernel-mentees@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 12:29=E2=80=AFPM =C3=93scar Meg=C3=ADa L=C3=B3pez
<megia.oscar@gmail.com> wrote:
>
> Due to the lack of an increment, qdev->release_count becomes negative
> after Log Out from WM.
>
> Fixes: f64122c1f6ad ("drm: add new QXL driver. (v1.4)")
> Signed-off-by: =C3=93scar Meg=C3=ADa L=C3=B3pez <megia.oscar@gmail.com>
> ---
>  drivers/gpu/drm/qxl/qxl_release.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/gpu/drm/qxl/qxl_release.c b/drivers/gpu/drm/qxl/qxl_=
release.c
> index 06979d0e8a9f..ad95f682ca01 100644
> --- a/drivers/gpu/drm/qxl/qxl_release.c
> +++ b/drivers/gpu/drm/qxl/qxl_release.c
> @@ -279,6 +279,7 @@ int qxl_alloc_surface_release_reserved(struct qxl_dev=
ice *qdev,
>                 info =3D qxl_release_map(qdev, *release);
>                 info->id =3D idr_ret;
>                 qxl_release_unmap(qdev, *release, info);
> +               atomic_inc(&qdev->release_count);
>                 return 0;
>         }

I don't understand this code very well but in that case, I would
probably go with a bare language primitive.

>
> --
> 2.56.1
>
>
