Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251010;
	b=f0nxHU+EiNToO6+sCX64/Glwp5EErshSFBnVJ/sCsjDiWAGkkjKnaaRMUhMhtBHylRXi
	 Y5zrJDIGmaAEnZE9bn7u0WpMKKMURogrdA3Fnbr/mq3IoDglq5v9AtS8FJLKcmSCr5nKb
	 O01A/D53RCFPNGo1bJy2rMVR0tcg8KWlDDS7Qoaw9MyJtDHGm333KVYozgn5rvbpHN/pM
	 T06Bo+3mw0EiiDxAy1CoRmVbt6WclA+apqqyd/VRCVLT8BjVEVHtRjh87E6e4tZPMxZdo
	 SlOIel/WK9y2e2PvA5ABdc+RmF3l/sHS5tgZokQXzdkhip7j6oQP8yEaXQb5/NUTMMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8a+g0TwBj8MIgAFrH398MfHkrR0VFbEtCgSiEokul1g=;
	b=4dapOI988brTO/Qk4c4aOfocwciLEBGE+CkKSqbw0A2JHo7THF3fzI/KZmy+ufppHoEj
	 hG49pn/6aI8ZgiFDS8LGr8JMyRvLMomyPRMAi6ufCufF8vuw+UJfYJE4SBpaN2gS67sLC
	 0h57kKFKTtJUe6HrJJUZv798EcroYpva5SFeWgKOP+TLb3yYJHNwnuIwaNXU5vNTBoWQY
	 K2z+GNITUV9EcMdeS25bWAJG6z6K/juNJYGPNtMgqLE4T6q6s5BsM6rdNpWll18HMZ6Qv
	 3v0e11Zu+on4gVIlPgoKVIvpjwTRuCcQEF2Ibvq6mZ/cRQZs8mSr3Hti8tCcCrDBZpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tY3VLBPD;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0184D606A31D
	for <linux-kernel-mentees@lists.linux.dev>; Mon, 14 Dec 2026 12:23:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0184D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tY3VLBPD
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48e09aa5264so1806157f8f.2
        for <linux-kernel-mentees@lists.linux.dev>; Mon, 14 Dec 2026 04:23:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251008; x=1797855808; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8a+g0TwBj8MIgAFrH398MfHkrR0VFbEtCgSiEokul1g=;
        b=tY3VLBPDbV+RIg/Sl8AElVyQVRfcOC5ufPGuVAk3c3ZjrSnHTW2JzH8ORJQeTu2I1P
         vmGjXL+ste1E6h6DPCrzJF3ure/O9Fm/rmFgDP8c4VQ4VlPGrUsBi28XasZHKegLSz1A
         8hxR3DzFxVfpNfyxxIGAYTl68ifsM3nBVukqe5ldiQAyUOv3DY8lIILFEs300xCh4iPh
         3lKOvURJypNSLJdZZYBaxVMKqmSiyARgX5IjAVbTSeiBYwBz5Rnh9tu0vPb9mnGDzA9Q
         0P+bTWQEKJI0QYJ/iUfBWFEvLtrHZqYsCZzB2VusaC/GLTMjD5LPY9IEocLPPdsjCzoN
         H51Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251008; x=1797855808;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8a+g0TwBj8MIgAFrH398MfHkrR0VFbEtCgSiEokul1g=;
        b=urDBfC13GayS8hfbRnH3tm4vWjRYIhB2VrV1gyLsm6YXArfypaHKidJDnppiad1hCB
         XeVEQjdOWT8z/hTdN2EODqxV9viCmBXrbYwNgLnFUfVd9M9u5GAtADpvxhxDRdY9i7cx
         e0dkpSrWl2FMHHEA3BRdXFcaQG3a9SD0QwOy8kTgyVp1AW9MPaW97iOCZwrNSxRFnZ9q
         5ItHxmFX/nu4e/7+wYwB6rszwc0D1h2MEO/L0qWvdX0n+bRnsnFl0mbSuQ3/CbX9jB8q
         JEaJJV7wW4U7mSUBMnuz1vdms9pv1IexbUYH7ys9Rag69gY7ZK0azqOXeu4PIF1BJtRf
         WG4Q==
X-Forwarded-Encrypted: i=1; AL+hErGUV4HZfzBv5j5Ez6whjm+dkazal+0bP0rTeAF/GawiQesi3JzZHVa2oXLgKWi48Yi2McAx7O0aajRpgsP1CfXEGvEO8w==@lists.linux.dev
X-Gm-Message-State: APuU4Z9HJoJcJC631GZUjZHBroqwJ1Zh4hqZpo9NUrP7EUkzbTcFXn4A
	eFmAp+p/+cpF75iV0tDDcXhCv0cnDMCzQdeR67kk2Wwl/JTh5Z1jBnIC
X-Gm-Gg: AZFdTZf0g0MtBeSixQ/UK1xZeI6b/AjZ9mQdSMeLIYyKwhOwEF7MEWIUiBLpidfU5N+
	cxfF6djzDVfWAsB9mjdE0eAIzg0C9yV4hFAdIH4b8QioJ2zNGGPXHJ70EK4ojTStvf1pbzXIBL4
	PCx1vXLxSedpCX0ObK6iz8dqCHi2hXp2ckA7BQvwfSV2CM6VmrP2Pxhln4QaDKq1j3YfdoUAoCF
	gPgqUoGR9CUCSZVcf66ODZ4KDUQZFeo7NLZ7+f+Uj0DckqxWAmmPnJxjpbF4qc9Fphkg9LARRVx
	61eUZJa30s0xc7ddxjOlx69Pp453ue92RjiY4+2YhNueRWRdazCBEKFa6ulmWf2KzLYOeHqmzQK
	CcHpdH8bCjA/+cw7DTAEJxsUwY8cyok/oXxK+yyFyVyyHBehoBbG5WKd5kkFEU5BDWZguwRuT7O
	Yee7KmTlPniTqp9gPFtpqOWIeGEkfFSEMxmMZjwdj5e6vSoCkzdnfJUu8MUCTLbODqTD0PkOQRJ
	tJ2BHXPcYn3MrQ+qWC8gbBLG9/DhFojGcLsIEw3jZBbIUgKvhdFD5qqDIvdzRH9fZokRnLK9Zgq
	OEaAfyhamUaL+HuiXP5TsAw77dn7w2FV622EQMN66GYyT/kne2fzFjNxN4gQ4UUboRxBfAfGo/J
	aMjAS1l5FSEWhtwZMd+krLYkEC++kiFUj8rJuIw==
X-Received: by 2002:a05:600c:8584:b0:4bc:3a74:5cda with SMTP id 5b1f17b1804b1-4bc3a745ef6mr65655185e9.10.1797251008136;
        Mon, 14 Dec 2026 04:23:28 -0800 (PST)
Received: from torre-GIGABYTE-B550-AORUS-ELITE-V2 (212.pool95-21-2.static.orange.es. [95.21.2.212])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a469bf6sm228872225e9.3.2026.12.14.04.23.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:23:27 -0800 (PST)
From: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>
To: Dave Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>
Cc: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>,
	virtualization@lists.linux.dev,
	spice-devel@lists.freedesktop.org,
	linux-kernel-mentees@lists.linux.dev
Subject: [PATCH v3] drm qxl increase qdev->release_count is missing
Date: Mon, 14 Dec 2026 13:23:05 +0100
Message-ID: <20261214122308.128822-1-megia.oscar@gmail.com>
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

Due to the lack of an increment in qxl_alloc_surface_release_reserved()
when the condition (surface_cmd_type == QXL_SURFACE_CMD_DESTROY &&
create_rel) is met, qdev->release_count becomes negative after Log Out
from WM.

atomic_inc has been moved to qxl_release_alloc() so that the increment
occurs in a single location. As a result, an increment also takes place
in qxl_alloc_surface_release_reserved() when the condition
(surface_cmd_type == QXL_SURFACE_CMD_DESTROY && create_rel) is met.

Fixes: 5f6c871fe919 ("drm/qxl: properly free qxl releases")
Signed-off-by: Óscar Megía López <megia.oscar@gmail.com>
---
 drivers/gpu/drm/qxl/qxl_release.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/qxl/qxl_release.c b/drivers/gpu/drm/qxl/qxl_release.c
index 06979d0e8a9f..46ffcd669b04 100644
--- a/drivers/gpu/drm/qxl/qxl_release.c
+++ b/drivers/gpu/drm/qxl/qxl_release.c
@@ -113,6 +113,7 @@ qxl_release_alloc(struct qxl_device *qdev, int type,
 		*ret = NULL;
 		return handle;
 	}
+	atomic_inc(&qdev->release_count);
 	*ret = release;
 	DRM_DEBUG_DRIVER("allocated release %d\n", handle);
 	release->id = handle;
@@ -318,7 +319,6 @@ int qxl_alloc_release_reserved(struct qxl_device *qdev, unsigned long size,
 			*rbo = NULL;
 		return idr_ret;
 	}
-	atomic_inc(&qdev->release_count);
 
 	mutex_lock(&qdev->release_mutex);
 	if (qdev->current_release_bo_offset[cur_idx] + 1 >= releases_per_bo[cur_idx]) {
-- 
2.56.1

