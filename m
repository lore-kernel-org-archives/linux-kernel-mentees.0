Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881173;
	b=dzZpeQrRE4LIDsHXfxvENecDXO2uyBgeBoe4CxiKtHLbTe8L2mkTWvLrm1iOVNnmGbo9
	 qLBmKYY/ewG6sanBbPD8kdEwEKV2iaGly7KOFh/luK0YbJK8T0Jkh+lAMJ8AkZSm0gB51
	 uXslCKpfJjn6fOU0DicI3kuh+QoG9vmf6/L42FUJfdJLFBBR8wMvflKoBPbOeaUcFXir0
	 DkTXPNNo6IY/pjo0H2H0s12qaKuzstJOvZicuzqTIrtPiplMuUddJecVaSvev1jufK/aF
	 5ML2fkAyH/SrAs+W5HJfIEcCsBVVU3+yj8dPY82Gi3cQdOPtb318/U2YVQAx7KtF/dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=reU/xt2gNgDJ4A6TvO7NSdWfLMswQ90NAsyozUYvt70=;
	b=lKk7BneUp+XBpIxqu29TX4UDA/PYvP5bQdxa9X77z6VgcuNhO5qvm2d02rWMaHa6viK/
	 aJwKSloMDbg/Vr2KvHgc1v1L56KT1sHNI+YAmjWmU++uO5kKBSy/kb5O0rT2o2aES8I4P
	 0EYHoGgowXfZW/jlTuaE8p4sv3k0saN+i/w8GoExjOHN5ion5S+o+rX1HfDGxRrjvC6zP
	 bzu4aSebRqnCg9xr2jibOu+rvg3Sb/w2+TrQXbJIqI+Eb+G31wXVQ0e+ITUGTBlOVdWiJ
	 VCDY8STfOzTuMMAJaAiMKZYAU66griNRrzy8YfQxT1yhUCZ9cQpg3BUQELBOZp2ihQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YkqYYgHB;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB1AA606A330
	for <linux-kernel-mentees@lists.linux.dev>; Mon, 21 Dec 2026 19:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB1AA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YkqYYgHB
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-49d05d51553so619215e9.2
        for <linux-kernel-mentees@lists.linux.dev>; Mon, 21 Dec 2026 11:26:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797881171; x=1798485971; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=reU/xt2gNgDJ4A6TvO7NSdWfLMswQ90NAsyozUYvt70=;
        b=YkqYYgHBAAkIgVyoOvh/ImVEIM7yEgslZUGGQhX+Dn5GXNKyxNTtB7fWTxJoqwTASM
         fEG6GsjTPhsThtp8nKoNYocHvWDY6ZfUvTPsE8tIardnJ4x+RoA+U+arGkH5SpJHSEXz
         3VXVHURHCf8QKVCvuW5MFvGG1NdmJuv+TxOTSsNzuFavSL9dx9eBaL/mOIfF6dF225ow
         PoZUEaK5NVlzEBX6gA3OyjO1qtRfROaVKC2OeRQ5ZqvQ+CCuG6Ta6Phon842EJ2Bjjcn
         8SVPpfUfED+O5YYN4i0ik+oxbz1nXDII+1RlnlxyJnOtW7IM3PF+KcH7Ausu5+IanFIH
         XPZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797881171; x=1798485971;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=reU/xt2gNgDJ4A6TvO7NSdWfLMswQ90NAsyozUYvt70=;
        b=GnkZRl20EYJrdVqk4VYByrCRGgelSbjAuE8KJ7QzWHm0MGpFMPUY7SK8hG9e3wUnoT
         sOHsYR+2aBI4FWJ/eshjIAR4UJqAetG3FhrZT96nT2+1dPcYftYO3kySfNmWcNf4pE4K
         SSiOBqZSF6E10g7gocMllJzTysQEf8kJ8xQQ/oPdU/mYl3OhIFXv5If+tvjQRJIC5Jij
         tejfVNJ/mqI0lXqHaizxo9UDTy68ZTL42AOmskxnjUnWHDi0txgZlHEWZH87y1hIj9DG
         TgE9P9GCMiiLTOH6QPgzKC0Jg2PaVdxv7OlLTNYx2PYnSSoRSHonvWNVqzl8wsZXh4gz
         Ot+g==
X-Forwarded-Encrypted: i=1; AL+hErE1u2wUd7g35vnbUN1AsGyGGnil9M80lruq63jREqDLutqJeYUVHH4/0I3Tw3cwJXXznGlNNgVdM49WcKTaqQnzJUwyRw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHScaa3hNZXhLa2UW15pRVxoKRGQMs3cNNuhVK15wzLObubMVqX
	lBKmLjup6axmxVwGtVRQvRS48SFBacsOdRAh+nPJkn2U8C5IB4btcZr4
X-Gm-Gg: AZFdTZedOuWVY3wGlTqOez27NScnfnn9kaZFYR+33pC8Sw4UGcNB6bAUvTMTxjNxRU0
	4x1BsdawtUvHI3W1wOmQ0sTEHzNhv2/C6e42KElmmvsYE0zVksS2zYkt01LWTXsSYNOpQTyOZA8
	Tjg/nP/KzpTLqsGe+D04gcj6zd2M60pX3mhPv6n+hK42/BcFZHjSN0n6rEJ7pS7NsB2pKp/dJJ8
	NDeuY1lD32D6Hpf8DKoQZjWzOvcqTs3GdZF6zZtxeGrG1t9zRGRuR2WGudDNTRHiFjSC/tuSj+p
	BBD0vMv1BZ+2vMWt6Au0x/cRh4EqWOL9K3eh2FsEV+yss+oXYaN/WJKlBTbkPxmJEHGWs6mWZqH
	2os33PjybiGGH6XAvruidIRPqonSnmGP4rsGkP7PxqPpZyYEBm9mThk+YxqxBgH+I7YqNyMJN/L
	ravywQkZkrj8XaU6+lO23K50uY3JhDMh7FRpEpyzrIvGst97Nus+qatj9bhLy6IXv+hRneMO+/g
	2bKlfBtmU1E7Dn31SsGcuigjO+cikN/K64SmRa2pqGlt4vijgCIz8RuFGTETSZbIyToh08ot1z3
	/WkVJ419nA//t0J7AcmhI/oSV0ETmVZuPN4u6DA8J9u7m8wAKqCb8p8OUJ+yLN9+Tv7eoi5Eh7d
	wE/KwdJUEbPLjg7hFFYRNTV00xBuq9oK/9cI9DA==
X-Received: by 2002:a05:600c:8b66:b0:4bd:8156:d080 with SMTP id 5b1f17b1804b1-4bdb2533710mr134277985e9.7.1797881171117;
        Mon, 21 Dec 2026 11:26:11 -0800 (PST)
Received: from torre-GIGABYTE-B550-AORUS-ELITE-V2 (212.pool95-21-2.static.orange.es. [95.21.2.212])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef902c4529sm16381354f8f.28.2026.12.21.11.26.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:26:09 -0800 (PST)
From: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>
To: Dave Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>
Cc: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>,
	virtualization@lists.linux.dev,
	spice-devel@lists.freedesktop.org,
	linux-kernel-mentees@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 1/1] drm/qxl: fix lost release ring notification in garbage collection
Date: Mon, 21 Dec 2026 20:25:46 +0100
Message-ID: <20261221192552.2467945-2-megia.oscar@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221192552.2467945-1-megia.oscar@gmail.com>
References: <20261221192552.2467945-1-megia.oscar@gmail.com>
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

Fixes: 3628e0383dd3 ("Reapply "drm/qxl: simplify qxl_fence_wait"")
Cc: stable@vger.kernel.org # v6.9.0+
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

