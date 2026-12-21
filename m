Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885658;
	b=p3zCUVilG5H2jAjARFs14nlgXzF5j+1qKc9WDXtzeDAbgYAumcmpplB6SuogEaAgwSyp
	 mSEI3DoFuI/iZdNLrey3GbEwv2Ed1lEO1lkLkfIIx/kzCRaAShp0CIKOYiHM79ahCFlAE
	 QwT0fW0ZKeuf0ykFTWDxUnkcErbUMDZa6BvaIF5K6dAiY13SaWzpj+c+AvoR7kQ0f7zJ4
	 r37WBXU4HkD84y64s7bya9zdNMdr03nhcuY1Wt7qHtu11GbF2bciC3MrNjsdOkDJ/F79M
	 diFrv7s6/dWZYdvZraDKf5J46sZGsuuYxIuGjtUGcCNgMR4sKfNW9mKGrfYZnNcLtnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dwiAoy6wA1bbK2ojMBW5yNcClsBy9wrEXbsa6d5pV0E=;
	b=s3Hd0kcj3gTMEk0jhH4fdktiWI7JpJUxTb5Vjba0sUnia7XNn3P0dp/gLvqDJRfIhjfW
	 mLtbmHPQ5mL8pUJa9w8Lq9lORVOCsHqTM1uyqBRkV1n8djb/jO6Fc/l734+IHlb0TgAsG
	 wM+WtcdnWW8KBvdmIdk611oyBU/vFE9qIqTHSHIvqNFDDbTHB58ifsZfFFUIFZoESt4iE
	 os8a56b+mZbg4xn5NRJ2wJd6w/X7p8GZHosbZYWG+hKEi6heqjxxaz9TICIwWVhMMnD3A
	 V/fabOxlQXNGJ0XFYjUFGth5VPNFZeLpGcLbiPgjZ+IA2wSjwgZriW8m3j98YQ0ZXlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ju66b9wp;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D51EA606A330
	for <linux-kernel-mentees@lists.linux.dev>; Mon, 21 Dec 2026 20:40:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D51EA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ju66b9wp
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so1356435e9.3
        for <linux-kernel-mentees@lists.linux.dev>; Mon, 21 Dec 2026 12:40:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797885656; x=1798490456; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dwiAoy6wA1bbK2ojMBW5yNcClsBy9wrEXbsa6d5pV0E=;
        b=Ju66b9wpS8xhVFelj29G6UuF622xVHkW/wS8EAuI4g27zGw8I9fYSqX/MKWH4WixQF
         31o18q1krEao8hVve1366A1/sexVVjkTAhwiqcD1A2M/eb1zHrvQy8WBHvjAHN2E2cwf
         Ko7QMEG5yEeOmD6xlH/BW97ALcZEIbaizfpHpKEIdPCaWgx5ksANGNwF84CdhW81FO9I
         UUZFSNoYMGfs0w4q4cCQLZpim3i9p8MzUtnBZQQtqjnDnDmzgFs0Oi+kOzPFEG1PcmCV
         mR1Ndd3/6bIaTrIS3G81Ilz156B8jA9MsAYU8RGiUioFat+UEvYUphPDKWBZJKuahGMK
         uPcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797885656; x=1798490456;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dwiAoy6wA1bbK2ojMBW5yNcClsBy9wrEXbsa6d5pV0E=;
        b=vr65N2slMJsdlP6lG/f9q3x6TKRNTGm4KKFDwe/YYKAWFga6Km1Gz34ZptaZcBdIzl
         vCK+QTnCW5LLB/0MWO1cIyp/sIYLB0+rHlNk6Mt0HQvBUCkXS66xtyRuw2gj8tAmky0c
         9lGFk8CNHLO9Z86gfH5AX2ZZ+JAlxITre3+1aX/YtchscDm16fwJiVdi8UDaYPZaURoX
         TbsVvg8P4q6e9TJksZ8pGRnNElpZLujaSOTPyRmU5FYGhHY+Lt2To5O3rVkHk1HiM4LB
         aErT1UXZE3b1JmqvcX/548xpRDm6BbxvtMHIKuRhnn9pzeTcgPHltj9MD5tYGqP9fDAh
         R9YQ==
X-Forwarded-Encrypted: i=1; AL+hErGH0Z5kAdK6uE5ka7gQwwABR4LMWBtAC7sTNbGWDzSBw0l84pA8NsMJCebyqBytqV5pydkmBO5f5nH4BCvd3m+s4XU+kA==@lists.linux.dev
X-Gm-Message-State: AB4q+uE+60culV2rgl537kdmfcVt+hBNerWnRFfcQraGyQZdM3B8AJsq
	/5YEcwvbM4kv5sSP29p7IvocH2cysQdCO8sb6UqgMNHS8BDEetZz7RMp
X-Gm-Gg: AZFdTZcShY8Ue9os9ESwZf1vNxRqE7Z7DcmHPjxKB4u4YL1ikpa8x4LNaZrNDAwEQlm
	mQQS/W1FGg6ITO9IzcXA923YDiLSBAMrhx/jgBqGpXA5oKX+SvE1XPs8cXV6kUku8k+gZ/C11HI
	KCAfqdfqMnX/Xhu1+JSYvyHJjwdeAiW0ypFr4/R72nVlkLya11crH6Gin1t9iL4B/stFblaI9sQ
	l3iwqTZRN0TH2OyhQ+nijbfJRSh2lbgCuDDfts4WnWvYsE8oNcPF7NnvEa6+05R2I21MRaf3ayy
	QAfwI9F+q0SeS2wTWZZP1Uk59Q7F9c9Wlp0UWqJCwCIISaXCFQfDOtCMqpT3sV9UVoCIPuiha9f
	dmH28H6DjEDDm1Sa9N9bgtYyLxDBVrGH04AvatTcnDw4EozbDk7AeCJpuYrUDIvmZKzwcIlRGJD
	uQqBGbTunLDSF7OPCyG1AT7nH4Bk70qHk141WQVr5hamMEx5x/B6jSYqNe8luAg8/rDLvBLDj8P
	ZqcLdrSqtS5LYZrSI0jYQVxj39QsQq9nBwaAOMaeSIOPL5vEa71hbjfAc8ItkWnjAD2gggOk6LM
	jgWERLQHzKwNitvYqv8u7VY+II3/Pzds03cdQixGryIhQizXuzaehLtAf/VLepBg0nRS4CfYrQ0
	Wj03UykCPZQArwtLACjQ4WNYi6//FnUSDSJ2B4A==
X-Received: by 2002:a05:600d:1c:b0:4bd:c31d:ba4a with SMTP id 5b1f17b1804b1-4bdcf85c60dmr186505e9.2.1797885656056;
        Mon, 21 Dec 2026 12:40:56 -0800 (PST)
Received: from torre-GIGABYTE-B550-AORUS-ELITE-V2 (212.pool95-21-2.static.orange.es. [95.21.2.212])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm184512185e9.0.2026.12.21.12.40.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:40:55 -0800 (PST)
From: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>
To: Dave Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>
Cc: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>,
	virtualization@lists.linux.dev,
	spice-devel@lists.freedesktop.org,
	linux-kernel-mentees@lists.linux.dev
Subject: [PATCH v2 0/1] drm/qxl: fix lost release ring notification in garbage collection
Date: Mon, 21 Dec 2026 21:40:38 +0100
Message-ID: <20261221204041.2476024-1-megia.oscar@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel-mentees@lists.linux.dev
List-Id: <linux-kernel-mentees.lists.linux.dev>
List-Post: <mailto:linux-kernel-mentees@lists.linux.dev>
List-Help: <mailto:linux-kernel-mentees+help@lists.linux.dev>
List-Subscribe: <mailto:linux-kernel-mentees+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-kernel-mentees+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-kernel-mentees+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test this patch, you must first apply the patch I created for a
previous qxl bug that prevents you from doing anything in the WM.

After fixing that bug, following an overload of the X terminals,
the system would freeze after a few seconds, displaying the message:
"[TTM] Buffer eviction failed" approximately every 15 seconds.

Before, I created patch for same issue, but different approach (ping
every 100ms to empty ring). I investigate deeply and find root cause.

I created this patch with the help of the AI claude.

Link: https://lore.kernel.org/virtualization/20261122151629.223013-1-megia.oscar@gmail.com/

Óscar Megía López (1):
  drm/qxl: fix lost release ring notification in garbage collection

 drivers/gpu/drm/qxl/qxl_cmd.c | 64 ++++++++++++++++++++---------------
 1 file changed, 37 insertions(+), 27 deletions(-)

-- 
2.56.1

