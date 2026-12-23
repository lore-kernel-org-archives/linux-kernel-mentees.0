Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005405;
	b=UgFDy+WtHwXXtCjr1cXHVDz19HZ5hnlzM9g9gbt8flRoIUFruyKnumUOEu/YFcuk2hVJ
	 lF4kRLpJ0SxGT/SdjxJg5Hc65aQGx1ddgpK/+A2QI7IQGpTT8QFM6Sc7PuhXk/ejAkF5W
	 9k6LpLYLj+J9jbCMn7ORudKdYyvC5VwCI72JzI9WLLpnzvWEQ9viEKuORB6GYr2AaS+qN
	 8eONlVJrziVrqISUu9xgcliOnTK4Dzmh4vs3HnetkU37lSZMxgbPITpKim4WYicC0HVB/
	 LJGTVerFEZ4LasNPZuQ0iDU7kEq1xH2XEHedv+3R9IT111rSCL9TG2bZJZNb5SLhnrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bh2QthhyyN0xfU0neEosovCGjKY5tQKqQktKl+x6ahQ=;
	b=wxEttXCSTwBAg4NAcN6F3nAj4JCFghu4AphFHc1RfooDsUMxrG+i44S6Yb1miKo2kofN
	 wkjKZ5dQ9kFP5awQOTXM1Njp+nUMxbeykWG+xMYe+yN8+DhRHqSbJXfJZgp1LSVwG1sKh
	 BIWoT5s8fMvS+irMJRrZkDXQJbaj22C8sToA92E/52nP7WdMeVeXaTTcIpER2aS6quDE1
	 oVgdjo/bJbcq/yIz+yA7Xoz1lOgrEYntsUTVM0D8qAH62rOYkZKH28dCRKIBRnm5P0hqQ
	 a+dusheLMvE5CK1jEmMCW2RFFUnPIAiWdU3VEuBJ0LVMsqw4BnEFVfuyq71snhn87RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=obYMMILY;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD07606A33D
	for <linux-kernel-mentees@lists.linux.dev>; Wed, 23 Dec 2026 05:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAD07606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=obYMMILY
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so13654145e9.1
        for <linux-kernel-mentees@lists.linux.dev>; Tue, 22 Dec 2026 21:56:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005403; x=1798610203; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bh2QthhyyN0xfU0neEosovCGjKY5tQKqQktKl+x6ahQ=;
        b=obYMMILYdA4isnkQm8jSVnOf1A7uztGK749m68AKlq1Fi8fKS7R0OP+2GSJWBNYOWM
         MZJlAyUX4vkrGur2t5U4ePeVx9i4WfyVwNOBgj8P1EJIJbbkgbK25HzFbcpw/CucWbdk
         BG/ZlqMjIi8OBB/XDra+WMzWlASvlT0OL/I8Km9NcTQd9arSwZvKHwed809+vmI/wNJT
         56Nnjdc0ZcMOYAsqG4nMBTkSjAwNd+x0o45st0EuTNExCzYEOp+c353v/rxQFvjru1+s
         JBLnCuYTRz27ggzmuatWYAIt6zw85I8tvaZ6KK3SjkwCmUqqmPvPjmFkWNuJ4r7qG4gL
         Keow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005403; x=1798610203;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bh2QthhyyN0xfU0neEosovCGjKY5tQKqQktKl+x6ahQ=;
        b=yqRnb96so6VkaXqb6d8RGIdVQ2TZSl3VXwTyjLMTSuyx2VC/Db+zBtpz+CmqJxFF2+
         7Afzpkq5fCcY9WXUYHjaSW4jlli4cRqTK3L2xa9Tnh/66VVq2ynhQRxMBMdguptlPtc/
         Z2s8S90cYs0AEoTHfhJiYLWmRxknDMxoo3Ebz3yLwjuKQp9G2wxV4lcZLeGeFOLgveH4
         XBR5nXlQR6itd7ZwIVprkvR1FhT4ezy7C3UsuE1vR9QrosWDxTJtpBixigHNDCyKmRQZ
         VIJ+c4tItZPSuwLf34Xp9Ag8QgISlUW2ZkkQbFcTDxqzFU7wzNq10DwUPkzPv4+Pffb8
         /laQ==
X-Forwarded-Encrypted: i=1; AL+hErHpLEuYzBianhOWu7bEwBPccNuMhCMMVWzZeBWeyHnS8Xp7ost4eVyOX2ZDmYre86Rw0DRs+za4K1H6ahfhLlvK+ea4Vw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFI7zUQRLUhHZEMzVRdSdC7QvZlfr0GtDoiGmdANewlKpwe7LP2
	2Sx4xZEVb+D0yhij5BCAiReSIjb78nQSxE1HeSyd3mOJvtaxhMbcefER
X-Gm-Gg: AZFdTZcJ3EDamYFbyBavLNXJi5C2mHPswJfKHpkXAdhQM6efp4qMSMsdpBvOI9iZ5vl
	+Sb0/fNChZ+MRnYqNaSBvNNsLkuKUqfUy8OAMkK2tp1lG0cxsYq7oMVmq3nBKDWmkpPkgBn9O8X
	vX3ONoaD3m4+hTISURsnAi6nkgZ7MMYwpyS3p2eNaJkYXIjSpxeRQUTixopz6m+cCuJO0GevpFe
	vqJ56ija9o4sw10q051K0BqM5Z73WtnFonix7FbGVuQtC3vgqQlnOe3NKSeADO0VZpZqPZj7qHq
	ECneWFecbewZXIqXIRmouLbDFXVfXe5fCTsO9a0wEp3HISeIk8aw0LlHDAsHhxTFW3xsvT6BA0x
	v0sbHV03LqlEV9eBI3eOOYzrF6aoKt3elZslHd61vhA/ZShEhlR5hFyD+UybrDZHO5IjdqkYlqH
	iuy4n+WCqwpEpC1d5/89D0nx7l5BEF/8i5AR/Nlo7W5LEcC0bzvh6tJQyrHGB3BwzOGH2f/nYaW
	hdJI8EQs/oZZwKZSlOL8t3wi4x01GgoCncs8P2MpFTVll7G5nEVSu2G3h6FODHeDit2OOTWb81i
	kwlrU6pRm/ut/60wDp4HN2mJD4Yb2uB5poBOpv1TN385U8e7LlbX6WolBS+DvGyEYiSBqxJNry1
	2i3jRRWNz9qisvBPI2Oy5/EQC+1N6yryNRJPz4A==
X-Received: by 2002:a05:600c:6287:b0:4bc:c059:a349 with SMTP id 5b1f17b1804b1-4bdcf895608mr73710825e9.7.1798005403110;
        Tue, 22 Dec 2026 21:56:43 -0800 (PST)
Received: from torre-GIGABYTE-B550-AORUS-ELITE-V2 (212.pool95-21-2.static.orange.es. [95.21.2.212])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46fbcbdsm161535605e9.4.2026.12.22.21.56.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:56:42 -0800 (PST)
From: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>
To: Dave Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>
Cc: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>,
	virtualization@lists.linux.dev,
	spice-devel@lists.freedesktop.org,
	linux-kernel-mentees@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v3] drm/qxl: fix lost release ring notification in garbage collection
Date: Wed, 23 Dec 2026 06:55:54 +0100
Message-ID: <20261223055621.431448-2-megia.oscar@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223055621.431448-1-megia.oscar@gmail.com>
References: <20261223055621.431448-1-megia.oscar@gmail.com>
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

After assigning notify_on_prod, a memory barrier must be inserted
(the order is critical), followed by a re-check to ensure that
prod has not changed; this guarantees that notify_on_prod holds
the correct value.

Fixes: f64122c1f6ad ("drm: add new QXL driver. (v1.4)")
Cc: stable@vger.kernel.org
Signed-off-by: Óscar Megía López <megia.oscar@gmail.com>
---
v1: Check if prod updated on qxl_garbage_collect().

v2: Updated Fixes and Cc.

 drivers/gpu/drm/qxl/qxl_cmd.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/gpu/drm/qxl/qxl_cmd.c b/drivers/gpu/drm/qxl/qxl_cmd.c
index 0be2c4334b74..514dbfc06505 100644
--- a/drivers/gpu/drm/qxl/qxl_cmd.c
+++ b/drivers/gpu/drm/qxl/qxl_cmd.c
@@ -160,10 +160,20 @@ static bool qxl_ring_pop(struct qxl_ring *ring,
 	spin_lock_irqsave(&ring->lock, flags);
 	if (header->cons == header->prod) {
 		header->notify_on_prod = header->cons + 1;
+
+		/*
+		 * Order the store of notify_on_prod before the re-read of prod
+		 * below, or a release pushed in between is lost for good.
+		 */
+		mb();
+		if (header->cons != header->prod)
+			goto clear;
+
 		spin_unlock_irqrestore(&ring->lock, flags);
 		return false;
 	}
 
+clear:
 	idx = header->cons & (ring->n_elements - 1);
 	ring_elt = ring->ring->elements + idx * ring->element_size;
 
-- 
2.56.1

