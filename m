Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885660;
	b=RGHTpQyT6PIGKCRcZuYrFXNCpHiZ4hlkL8ZwlDUsXXpCAyjQz+59K8HMkJPHkU6GcDJt
	 y+SPSyWTTbrPMz1aJjb6ojSnVNQ8FA9Ctx+KrYkfw4xBrjAwXH1AKrQSBpjriFyd5LriF
	 Gck/+GMM0y+QvoW7WeRovmyLeXQQejx1TKKrh4nkYXpl1HVC0e1e9NuYAK03TCgOhfyrd
	 VK6yHDNUt0nqhEe+Yl9wR3otd65uqf0KNMHUKZ4pLQ9rjstkx1senFYo8eARXhgrDOF8Z
	 APQoQOIp5VlRvJ77RhwHmX/mphVBd2AhnNRSuC8GDA4mtcLMz1On+XLZIV4ely6OBZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Y17iU/Zb8MHtK0MJkV141TSLU7qEcYZlDje2lN8Moak=;
	b=PMwNUXvT7eh4/o9jUqIxhEbyq2/ACh5xRJJRq44TASRDxjyaIPRx2qYDDrik3ank05Q4
	 B1rfHZ444QoBJ79v2GYfDPS/5eV6uh6j0EobqisaXiPSk33RmIisIXcWE/1CX7igXXUSI
	 gRFJcXYD59SPMhNnKKi/kwfPx0U/U7ZQ0J4LMrY7M/zqDlnNtjOQuk1VeNTLQZCeySfeF
	 qqeta3pvhKK694Gq9fDxHbcjk1WFmMadqoJSz/xdaiSAVdrIHUgMFtSKu/omCoXxNS7bT
	 dgz14ZbI1Z3WxuQ52fjXmyPlOpzmTgUzfhIhXMdcAKUF5FQUX15ZTWb5nWlrysZMiCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iibQzSy/";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA3A606A330
	for <linux-kernel-mentees@lists.linux.dev>; Mon, 21 Dec 2026 20:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DA3A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iibQzSy/
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ecbcb9b17fso35559f8f.0
        for <linux-kernel-mentees@lists.linux.dev>; Mon, 21 Dec 2026 12:40:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797885658; x=1798490458; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y17iU/Zb8MHtK0MJkV141TSLU7qEcYZlDje2lN8Moak=;
        b=iibQzSy/Gfp9oX2bDp/QCMqKpfr5090U/9G6zc3dJQwiNXYf+2d/BFEJ0vfktygBV5
         HtCfJBuD/OOy4xRqnucLQwIvev2BY5+Ho4b895bafRrLOHuLqi1T+yHNZ9ZG5BCanzbV
         BMzoVaWORoZwCspRgHeYCDFfGaassH72Vds7e0ZKgUpeNWO27vVCynTLQ7lPWggRXL4U
         jit/ha2jo5san+s3+R8Nr1zzIrJXWO7PQJGMf3twMlfSqkVJkjoWOckCEoIo5KAkbriY
         ujTJhFIkMpA7rT344/L041mlbIO8o+HIUaAxSEgZy6JV3f60+LlboJ9WXnpooXvu8Q3s
         0//w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797885658; x=1798490458;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y17iU/Zb8MHtK0MJkV141TSLU7qEcYZlDje2lN8Moak=;
        b=WUuGOpFD86VVJezrPFrZf46SlEK4lcf7zZMzZP+Gx8E1E65/Sk/OaT6p68Jn7NHpMc
         +6N1kvvwOaxr5+sDnP5qMFRWK7NAQ0jLVV800f7XjDJq2TCiolAmyBVOv+t7coyoJQud
         Uftl56qKQmfa2LROIKI065UNj/fQBATzxmxF8b3X39QCHMUGx+x98Nv/PdUw357feRdZ
         M78jKWK9Jdb2h8iTuTAj/SRI9QwmMqIIXqhcpwVPKHeJWH+9HeyjZAh+GLY2YOkzk7RE
         iLhcBRG6cwEKFOgKzy+rEb139dHkOSX6KC7xgm2p8mkWsBbgwHKR3SVGkNuqZOjZRYLw
         zYaQ==
X-Forwarded-Encrypted: i=1; AL+hErE/WoY9lqmczbfm9AEDjI2hlFCEZZbeHyhPv2T6vPIO6G2nFzfgSKwPNXsjpsUmz0g47qTbwLAwgYVHOZ11PceOeKvBYg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFToNlWGLmBHfp6RqAHF0GDpP76pgAnpVAO8Jc0qHidSzJaR9Jc
	pqHHpjvdq03uwCesXfcTvMY4CyYRq2NS3NV4xmMh3lIXUAtQ9n94Qyvb
X-Gm-Gg: AZFdTZftQ2TMfXk/BlgDGjdJBhz0HHS5awiQnJBsJUPdk7GEaYWSLQlp4JVJ+J6BYN6
	f/HU1NBZ+eH698zKi9XAMgs7yWXcWixpGte2KK/uO8pJdiZ22YXdsvyd2qAWxVIiNXhG63QC6pZ
	ddhKxT19Kyeobsh1CVJR0R5Ef716epKdeaCvR8cfOQLRliL1Wi5WVLAGLMxuZhOlfANll4asDlI
	sV0MUNkMOTnAMeWWb/WzmURX01RPxeDISQC6CrI5+0hmra9x9CLLZmEPJn+HIBgsstH/Zii7tbO
	PgYCYKXbdxJesWRaoEiNic32Uu928dxOo3LZPukvDQyXZUPCvNXN2HYm+acgG3mI7LRDGQFZFki
	1pRj7A8HrmvcF2G90E5XG6xVKZnvV3oTTrkD4qC3f//zIFIOhnQ0ezBAidLpEtg/1/0GFwdXs5W
	zj10HvzBueX/gIQSUXrUNzRff1SkJ2v+aONAatMH5jumvJjkW00KCPruTGw8uygOvYnbRmPUpWw
	PYCmyjcXqLgZN1Vn5i01zXPECHNzcudwJM2NuTLLObAAD97ozm3D/BUXEj4r9Z0ONx8isQHwQf0
	eWBL9hI5ChkjiS1IFfYj1gJL8koBvjXfDBK4aHlynh9TzOEQf50lotfZWqC6f0mIhR1imfN3hki
	BXShg11C3clSAsoDrG6ftbWF2KX3JMdlsi5+l9A==
X-Received: by 2002:a05:600c:c171:b0:4bc:2bfe:978c with SMTP id 5b1f17b1804b1-4bdb258b2a6mr119522445e9.26.1797885658048;
        Mon, 21 Dec 2026 12:40:58 -0800 (PST)
Received: from torre-GIGABYTE-B550-AORUS-ELITE-V2 (212.pool95-21-2.static.orange.es. [95.21.2.212])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm184512185e9.0.2026.12.21.12.40.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:40:56 -0800 (PST)
From: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>
To: Dave Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>
Cc: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>,
	virtualization@lists.linux.dev,
	spice-devel@lists.freedesktop.org,
	linux-kernel-mentees@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v2 1/1] drm/qxl: fix lost release ring notification in garbage collection
Date: Mon, 21 Dec 2026 21:40:39 +0100
Message-ID: <20261221204041.2476024-2-megia.oscar@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221204041.2476024-1-megia.oscar@gmail.com>
References: <20261221204041.2476024-1-megia.oscar@gmail.com>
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

After further investigation, I have discovered the root cause of the
stall, which manifests as the following error:

    [TTM] Buffer eviction failed

I observed that upon exiting qxl_garbage_collect()
—just before the error occurs— the state is as follows:

[   45.461983] qxl_garbage_collect gc end prod=3685 cons=3685
               notify_on_prod=3686
[   45.483887] qxl_garbage_collect gc end prod=3688 cons=3688
               notify_on_prod=3689
[   45.519273] qxl_garbage_collect gc end prod=3692 cons=3691
               notify_on_prod=3692
[   61.996800] [TTM] Buffer eviction failed

This indicates that the host has pushed new data after notify_on_prod
was assigned. However, this new data will not trigger
a notification, thereby breaking the notification chain.

If this occurs, the process must be repeated.

Fixes: f64122c1f6ad ("drm: add new QXL driver. (v1.4)")
Cc: stable@vger.kernel.org
Signed-off-by: Óscar Megía López <megia.oscar@gmail.com>
---
 drivers/gpu/drm/qxl/qxl_cmd.c | 64 ++++++++++++++++++++---------------
 1 file changed, 37 insertions(+), 27 deletions(-)

diff --git a/drivers/gpu/drm/qxl/qxl_cmd.c b/drivers/gpu/drm/qxl/qxl_cmd.c
index 0be2c4334b74..75d04d204257 100644
--- a/drivers/gpu/drm/qxl/qxl_cmd.c
+++ b/drivers/gpu/drm/qxl/qxl_cmd.c
@@ -217,35 +217,45 @@ int qxl_garbage_collect(struct qxl_device *qdev)
 	int i = 0;
 	union qxl_release_info *info;
 
-	while (qxl_ring_pop(qdev->release_ring, &id)) {
-		DRM_DEBUG_DRIVER("popped %lld\n", id);
-		while (id) {
-			release = qxl_release_from_id_locked(qdev, id);
-			if (release == NULL)
-				break;
-
-			info = qxl_release_map(qdev, release);
-			next_id = info->next;
-			qxl_release_unmap(qdev, release, info);
-
-			DRM_DEBUG_DRIVER("popped %lld, next %lld\n", id,
-					 next_id);
-
-			switch (release->type) {
-			case QXL_RELEASE_DRAWABLE:
-			case QXL_RELEASE_SURFACE_CMD:
-			case QXL_RELEASE_CURSOR_CMD:
-				break;
-			default:
-				DRM_ERROR("unexpected release type\n");
-				break;
+	do {
+		while (qxl_ring_pop(qdev->release_ring, &id)) {
+			DRM_DEBUG_DRIVER("popped %lld\n", id);
+			while (id) {
+				release = qxl_release_from_id_locked(qdev, id);
+				if (release == NULL)
+					break;
+
+				info = qxl_release_map(qdev, release);
+				next_id = info->next;
+				qxl_release_unmap(qdev, release, info);
+
+				DRM_DEBUG_DRIVER("popped %lld, next %lld\n", id,
+								 next_id);
+
+				switch (release->type) {
+				case QXL_RELEASE_DRAWABLE:
+				case QXL_RELEASE_SURFACE_CMD:
+				case QXL_RELEASE_CURSOR_CMD:
+					break;
+				default:
+					DRM_ERROR("unexpected release type\n");
+					break;
+				}
+				id = next_id;
+
+				qxl_release_free(qdev, release);
+				++i;
 			}
-			id = next_id;
-
-			qxl_release_free(qdev, release);
-			++i;
 		}
-	}
+
+		/*
+		 * Order prior stores (such as ring consumption/state updates) before
+		 * re-checking release_ring_hdr prod/cons in the loop condition,
+		 * pairing with the host's ring producer writes.
+		 */
+		mb();
+	} while (READ_ONCE(qdev->ram_header->release_ring_hdr.prod) !=
+			 READ_ONCE(qdev->ram_header->release_ring_hdr.cons));
 
 	wake_up_all(&qdev->release_event);
 	DRM_DEBUG_DRIVER("%d\n", i);
-- 
2.56.1

