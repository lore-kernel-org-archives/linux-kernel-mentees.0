Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047558;
	b=lxVCI8hPdu0RaWa9K4bMSJClFDk6+iW3A10VdBrA3cccMdhR+4Sr5cRg5kcSuYhrSWap
	 flMSvWeHFxkREckOtYxpSGf0wlSb+zWL4TYxnUkTnxEhdqrLI8qviW80NNXqp7UtkkO4/
	 pTJ6s+wyF09Z/DC1Y7u/mdumZN9YX/Hhc4XdysfTenqyhd5xnz1jBfowAcwioIIWbbTpy
	 nK9TO1ay4PlRKTQRwiy8nhFESmOaZOlQ5DwuXU0I01RjvfXwQzcNwn4m1hCIIPzi9g9hP
	 pmvfbnUMS1jMm3yYJn+vx/VakSXiH5SwGEcXn8qkDM+/4f6eIOftAvBK2E7+8CGO9Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xuOkXJuPUe4t0bhRYUvosY1YEvqSBp4NqVOb0Z+tV6w=;
	b=ge6BQMfM48JjBbIBupHuIQq+okahBVlWbHZYVx9e8nx5NJEIvKrPWA+4htgL4HHAxSIP
	 T6orqj1qw08BUEPY1G/5/9EZLNe5V0ocNltXYVJsbQGKrPTq9jdBzF+piHF0Syc5z+NkI
	 XWYAXAyqdHG1Y88q0D78cQ8w1bqymeSvSdOC5L59/yyBNhBzdOhJEEc2fj6HdPgGYYUKm
	 ysEwYLkgrXZR8bYeA6SUidjCweAGcLp1OeYZpNn4mImvvBIazPU060lIpK/nVJPaHd6kQ
	 Q74OajV9IkIBuBa4PIW/GwUfSNa4JXjlbZIna/vpuFMWSS0j/6Y30p/jrCwUAVVKq5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cz6acMMP;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BB6B606A68D
	for <linux-kernel-mentees@lists.linux.dev>; Mon, 30 Nov 2026 14:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BB6B606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cz6acMMP
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso100849345e9.3
        for <linux-kernel-mentees@lists.linux.dev>; Mon, 30 Nov 2026 06:05:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796047556; x=1796652356; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xuOkXJuPUe4t0bhRYUvosY1YEvqSBp4NqVOb0Z+tV6w=;
        b=cz6acMMPinXxRnmbMRKpw6gdY4czD9NtHfb+sZXcddDLz8UgqTDOFRx7QCcLe9/Oxw
         G25DI6eh/hysdXJZjdFLWMtXkR3glsifwKBmj8GFBRMuJ7oAv3LMwGKk3UiSwV8AkRds
         THbmZWJujJjzydCizNmJhUNru1lhaWjwM2JgNGIocLtduvWh+XxTYcS5e69QtF+zmYT0
         YtREmDzFJEMs2Wd3A2Hot6DAjf99ia9JykAxweQHpt9SZ0YswCoiNaouR0FwI1ikIpuL
         qmiSQlUtY5QuB5EOWuOGnhqmijLO4gWTtkqQrNn+XmQgYGT2WBTV6xAm3unuF8g4iwZ+
         4/DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796047556; x=1796652356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xuOkXJuPUe4t0bhRYUvosY1YEvqSBp4NqVOb0Z+tV6w=;
        b=FbuwKCiP+ANxlkj/n9flfdUgZ7r5iOatNDHmYf/tv1nhRuAWXuA1gWixGUp6mtgeqo
         tH4zuWmF4QRDhk5iGc3Ukx3nQkHIZ8odyie7R2dZE8IpuV7MJC5pmoqrV+pbEFfe+vmA
         mSB/X+xMNjnk9Wmqo75RJLH9aaDbTFFVXLY8xeFa1XRkz56YdHgjtC7J7w1kqUK4xdsT
         WF4Iwj0U5KW08zk0NSN+vPlW/Sq06jToLCmkXfGd9OLqouZcjA2np9zGsIiYdZ357cYB
         1akqz6PW1SV/D6rJ5qgTB7WhYdXgxuMm8HrBIKZzPUqs3ZFu+K5CTx4V7edmmb/Mi7ox
         RmkA==
X-Forwarded-Encrypted: i=1; AL+hErHUUqiFzyJuID+K7A7wmviuUIk7V1B9Q2s9O+tUK00w5ry25HES2nA+vpXjjWhZYFejXQEuxlavD56p7jpYiZjABye1Iw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9whBtnXLJf7zKaPWMexY6VntXXc/ZLbIGuTQvp6I5ft/bTlxZ2
	kpWuu6qPXmjUBBBiOkdeToqp6mO+VGCY+gWKYBDroTdqn8kAe1j+8VuC
X-Gm-Gg: AZFdTZfPnUEraeC0wt2bh4LyzzomLaU7Lbo3dgXK1/gzj6I0zSLKKzWdF2UVowYII7t
	LOn90Pv/9njcy5o1wpOb13nJiA/s9FMxO8rMCV3JhOUtKH0DjJFajcYD07ePHzJtskSeI6RN1WN
	bxzVe2OkXZwm69d/KFG7e0xtbbkAYYdYgn+engf4tLK3+ZqYKd2K9lP4ZU7g7bHZ9eHvfIUna+o
	QlezsseggSyuUpO4687MxF4BgO+FTPuoKDi8pcsM6QtByjw/9EwGJzaiKBlSBGdIxoS30t9ci/q
	+XpyCe1i8PqSv7qa2zIjv8PF9TO4i80qbhuOi1I7lEYGrZqe915yZbwqoT1iDnESS2cj7stz2v1
	DL5gHYkYjyZ08ETbD66JJ0XQYt/y1MLL4XN7y328B0pVh4+q2G3nik/J0ZGXmRxiz4vcQig5GRc
	7yIdfUttj8IJU5NjSeilkB8Q//ITHROwF0mpJD2kx2eAYD97DMtMBFIWcuYJhn2Z2uy8nkUnI30
	OnW1d477mVy/2LwrQN3KeqaXOpt32lkkkwqfnK0TcnskbFW4L0JZOgJdeBXg2j2otdL5aeZZRYB
	+kEVhc+2OS8EZo9Y4wM8nx4pG7+EvUO8KO78Hm11HmBfV3uSv9S28RX8aZ+lrPnTiSkk92Yoq2s
	AKAJxwN2058DUP+TkzsjpTixlNhqtEugvffs6VFtzaKQ=
X-Received: by 2002:a05:600c:1548:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bb88800013mr711415615e9.6.1796047556103;
        Mon, 30 Nov 2026 06:05:56 -0800 (PST)
Received: from Raghu007.. (sgyl-44-b2-v4wan-174108-cust110.vm6.cable.virginm.net. [80.1.81.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbab390cf5sm500595475e9.7.2026.11.30.06.05.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:05:55 -0800 (PST)
From: Palla Raghunath <raghunathpalla.0209@gmail.com>
To: wozizhi@huaweicloud.com,
	yukuai@fygo.io,
	linux-kernel@vger.kernel.org
Cc: shuah@kernel.org,
	me@brighamcampbell.com,
	linux-kernel-mentees@lists.linux.dev,
	syzbot+422b372cabfbaa528725@syzkaller.appspotmail.com,
	song@kernel.org,
	magiclinan@didiglobal.com,
	xiao@kernel.org,
	neil@brown.name,
	Maciej.Trela@intel.com,
	linux-raid@vger.kernel.org,
	chengzhihao1@huawei.com,
	yangerkun@huawei.com
Subject: Re: [PATCH] md/raid0: don't BUG() on a bio that lands off the end of the array
Date: Mon, 30 Nov 2026 14:05:53 +0000
Message-Id: <20261130140553.8067-1-raghunathpalla.0209@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <b7fd32d5-ae6f-4eb4-b02f-ba27db86ab5d@huaweicloud.com>
References: <20260923161729.122240-1-raghunathpalla.0209@gmail.com> <7f55f471-867b-47a9-8f02-f65adaf6cd29@fygo.io> <b7fd32d5-ae6f-4eb4-b02f-ba27db86ab5d@huaweicloud.com>
X-Mailing-List: linux-kernel-mentees@lists.linux.dev
List-Id: <linux-kernel-mentees.lists.linux.dev>
List-Post: <mailto:linux-kernel-mentees@lists.linux.dev>
List-Help: <mailto:linux-kernel-mentees+help@lists.linux.dev>
List-Subscribe: <mailto:linux-kernel-mentees+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-kernel-mentees+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-kernel-mentees+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 14/10/2026 07:31, Zizhi Wo wrote:
> We've recently hit the same takeover issue on our side, so this is
> definitely a real problem that still needs fixing.
>
> I noticed the thread has been quiet for a while. If you haven't had the
> bandwidth to follow up, I'd be happy to pick this up and send a patch
> along the lines Yu Kuai suggested.
>
> Please let me know if that works for you, or if someone is already
> working on it so we don't duplicate effort.

Hi Zizhi,

Sorry for the slow reply. I haven't had time to do the level_store()
rework, so please go ahead and take it. Feel free to Cc me and I'll
test it against the syzbot reproducer if that helps.

Thanks,
Palla
