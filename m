Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239906;
	b=LI4zeCPhnS6nB+u2opLP7uP4qbU4TWdyf7Ygf/r6P8bnVdvGgh8/O2+dBfRaanGWcDh6
	 +oQB8Z+UKeFGZp2usWqLTx/ATNibLY1ULC92C62o3K0xxChaNX3t5uMjrUudyv8yTGHVP
	 4eLYb52Vxl7FamFbxH275D5EFNj86/ppE+pWVOCKUNRdlUMkEBHuW/H8M5So0uvztLb+a
	 pJt6MQG7gLzZr+SiZsyXBBAYXB9EOOWo6BrDjq8bhlgHhznWD5vKAzX13zmGtp/QB02FJ
	 DMEwWZS4YHVnXV9nivoQx80XpvGCk+pT3fw39oQtwzT6wR2XPrpiAIKvlGddJMDNY4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7ec9CN/v39uwbIJdtHWFZ7tzgDvv9A2VoFXKPJ5lWzI=;
	b=qHEersz9zbs/PHF5vA3WEU6SZ90vem8L8a0PwK9Y66xsmaI4/bNVa5B62Jid10CRRe9U
	 V/cF+8VeOlmaawJ9FcE22S/f+FHj8UuZWiSftSJpqFAoNIuK+xyNv5ejVMqlU+GSJ0sIA
	 wEHzko/KVMfb7LkCCz3nNPi2b4vGYeOo6E30Dp61wyvbpWtaQtRg1bYRU+2G2RGrTS0L3
	 gqlBAofZcDtOgZBsMeBpuiJfUe7dekcMpzVWFXOQ9nXnmkxFMoCnlzDGI6o19ZR+i9C9v
	 ynu2PhtCjYJqYwl1GoSPW2OtmjGIXYvsUEBY4QaRvV9e+HIwjoB2eHoQmN+YJEM3jww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJtH7865;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31FF9606C83C
	for <linux-kernel-mentees@lists.linux.dev>; Mon, 14 Dec 2026 09:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31FF9606C83C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJtH7865
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso1877722f8f.1
        for <linux-kernel-mentees@lists.linux.dev>; Mon, 14 Dec 2026 01:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797239904; x=1797844704; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7ec9CN/v39uwbIJdtHWFZ7tzgDvv9A2VoFXKPJ5lWzI=;
        b=AJtH7865Tx6K+nbJnId4a3yEtQ5r+d/X7NPy304XfX/ks1SmVsMkLLWH639BxOqlhi
         Q3uk4bmrzZglgvGy95ydntqxTC+Ieud5wVdt74Zv1kDAVZ8LkJQRnsDXBSrziaJ9FvZY
         WiSjJnIq7srwl9al+l4omMSq8TsqIHPPIzBkrCGDzpQk/PRzclnwSTkzr0g6tzUqkW1e
         GecJAW1dD5sHHg94ykJ6gZuzWcGfyKf9mC2L0qsYWCRUvsjovDEBSwSrH+Y7rI3S/dXy
         RusRWeGorIwxoJc/Nb5QQBhzz47nSRWU7K968o+kvsWReCPw+E7ZT5CdIuqztCP+hCVX
         eNkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239904; x=1797844704;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7ec9CN/v39uwbIJdtHWFZ7tzgDvv9A2VoFXKPJ5lWzI=;
        b=lUnbxWhBiFSWvP1Ctlm0LTKZ9U9qoEqP0yXHANr8ZaNzw8Sqo/zQnkW2kuB8s1PxwX
         yzxLZLzdGhghBGTIgXcTbfPjAqRccNtKgf3DbEDpP4XvBoRoKVv+xCaP1d/DVA3etWaX
         EmA2JE8kx84Fs/+JUWJvjwxX27n7vnLBodY65gdjxzVrd47+dwaBBsZpsTEs02PXJRys
         BhqtxWOpCO8JwlnoL5NDm2BpZCMh5CGfOlFpIX8p7Lfh3vBT01O4vbJofmJ6C/bhCFtb
         WROp5Ufem7ZQKolbuQ3AuQ4AKyArcdJF7tUlyKqtjNAq2HpSQbKMWpNYDrmFER8hpvcx
         7V1w==
X-Forwarded-Encrypted: i=1; AL+hErGzTJISoYMLG8r5zc4HvqVEXwvbNLb2SuDyUV2l1mG6y6RnWfuMKFvI7XF2yITtc9tJJOpHKZCJf4uRzZd8RQZ/EgmO8A==@lists.linux.dev
X-Gm-Message-State: AB4q+uHEhk4jVOqF5e03Df2KF6oTOldutGeL9jLmPZWsTUi5FisZLdt9
	NFaRTCYTJ+OzuHDnli/iHdPbqoRrxhkZfbYMk5o09FBUEK6e71PJhI4s
X-Gm-Gg: AZFdTZdpxMbT324Oh3zRFgaRn3zjSfhDpDn+sFCOiugvQa/WwS+TPwAh9JzbW+aIy+q
	yPp8S4kGGnqbt2/t844v7PcQHoMc02v9F55fXIZnSRL1ry0dMyne1eTUvE/lC8K7qpYBEYVnQg/
	ARSgvSJqTv2+q9PI4hlwD7eVttHm7GcDWUDX14ZFY09i8VBMOSE0sHexqpZ9C8Rt8kV2SqEIvKo
	8xFq+su0T1tgqLPZYtp/c1Tk+2H1+YrXwJpRENQUkoMOM0qxrEqVTCbUEFDyLuGHlA1BA23fvDU
	iwoDhWqyx6hZEIiT09PusezcGxEbG6S8bz7ReS0XdPaCmPJda2jjJBT3VzyMr9xIXUy3cU8PSqu
	9dBUqpDHR70wu9v7JXTFduSr3NO8wQI1TYDeenZIwbSarHOKDjuAMEG06tortAnJLx8o6db0FEa
	3G2lPLvYfAz/yi2KuS9sILLZ6kFibp6i8Kr7tYvuZXWR6YUuwbuFkTqc4sywQUvp/qXPPKhFDje
	R2D0ykvqCMS7mMI6J45iOS47Hf7CoWn58g9kN5i2c9kDLmZa3UZUO34ci2ABr46fx8caBdRr5H3
	peCxzdztsuZtDsLmpI68kshAup0Q5164ZvQsoMjuET9uzahmN4Z0htjzpWJde8DU4WZ6yuTSx+8
	ZsXF22TL6KBLGan/j8mUl1HH+cmMeuw9VXM3PkQ==
X-Received: by 2002:a05:6000:200c:b0:4b7:6dcb:e909 with SMTP id ffacd0b85a97d-4e4b71019b9mr12058366f8f.8.1797239904358;
        Mon, 14 Dec 2026 01:18:24 -0800 (PST)
Received: from torre-GIGABYTE-B550-AORUS-ELITE-V2 (212.pool95-21-2.static.orange.es. [95.21.2.212])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cff1sm8789159f8f.42.2026.12.14.01.18.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:18:23 -0800 (PST)
From: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>
To: Dave Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>
Cc: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>,
	virtualization@lists.linux.dev,
	spice-devel@lists.freedesktop.org,
	linux-kernel-mentees@lists.linux.dev
Subject: [PATCH] drm qxl increase qdev->release_count is missing
Date: Mon, 14 Dec 2026 10:18:10 +0100
Message-ID: <20261214091815.82054-1-megia.oscar@gmail.com>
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

Due to the lack of an increment, qdev->release_count becomes negative
after Log Out from WM.

Fixes: f64122c1f6ad ("drm: add new QXL driver. (v1.4)")
Signed-off-by: Óscar Megía López <megia.oscar@gmail.com>
---
 drivers/gpu/drm/qxl/qxl_release.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/qxl/qxl_release.c b/drivers/gpu/drm/qxl/qxl_release.c
index 06979d0e8a9f..ad95f682ca01 100644
--- a/drivers/gpu/drm/qxl/qxl_release.c
+++ b/drivers/gpu/drm/qxl/qxl_release.c
@@ -279,6 +279,7 @@ int qxl_alloc_surface_release_reserved(struct qxl_device *qdev,
 		info = qxl_release_map(qdev, *release);
 		info->id = idr_ret;
 		qxl_release_unmap(qdev, *release, info);
+		atomic_inc(&qdev->release_count);
 		return 0;
 	}
 
-- 
2.56.1

