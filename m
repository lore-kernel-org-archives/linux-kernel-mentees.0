Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245544;
	b=s19uwNDWxllfQRP/9rrSwcvx91UYJAD/ZqspclziZ4TPaEA+Aec9dtLko4UGtL4rceot
	 JuQOHN0Ygu2Nk/g8yfsuTvsalC65Y0DYYwJZJ2B6iF/1N9jbwiUIecAsaSlZqit4WQBmR
	 XzaIrHtimTDBxnoIG9k1Jy+QQzcA6RF6Co9qkLFl5Yfati9xZfGEGw+Xx7jaCFqPjk7MO
	 iytWHwIjjQJdbqNer7tz3JD2ssFhVOCG98g9SeAdDaazZQqgtNTiose2qLSaCfJ2AV1kq
	 LjNe830q6E2NxnJdSoZ/xq0ooim5lKo0c2DkxpJOT7eCLQPWn5u07c/iV5JaW5qjCyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=grlEmUNNOm5Z5g7jCzLLYhlDjWV+0AigwsutBWolM4I=;
	b=hAdMp41xOWCOLy0TbLw33TwQDO6YwmgF/5cpDvz5Fj/mqktrEt+fqa4oo/54qvD3Yb4g
	 G4rIrVLxEtyzYJaAGIyP0uZkJ3eSjSmnFfl2Cds/E2UHg5C/oeV/BJaMDy9ZEIPUF0Zai
	 ljsAhvt0sx29QNP5FuTANxAjahLVLMkAnoWrUnk1Yn0FeeFa4jDg8xRAjFZhSIFkRIL07
	 94aM567xzHtKOUXU53g5UuzaahWMDixmUYCNOwnjUx+W2QkxM/G0VKMLzX6MBvfAlLPpO
	 5vbFhL5H4/FzJfb/L8q3y7I/gP30rBbDWM7ZdC+T/kjPxa3mCnDAF62Xv+Xn0Ve+rMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FWf8kwHv;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3942E606A327
	for <linux-kernel-mentees@lists.linux.dev>; Mon, 14 Dec 2026 10:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3942E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FWf8kwHv
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso2359540f8f.0
        for <linux-kernel-mentees@lists.linux.dev>; Mon, 14 Dec 2026 02:52:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797245542; x=1797850342; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=grlEmUNNOm5Z5g7jCzLLYhlDjWV+0AigwsutBWolM4I=;
        b=FWf8kwHvBcT/idn7G+hHGe0IQxLZWEZL6BLUGtWYjUfNPa/xWuqbYHeXMZk6ajdYgh
         JAJ/AVat59uozPROFxxavD9POf0i4C3/3ViVQK6mAz4yNuChohEkljdeVXhnYMgTgy0/
         /cxXvmA05VhwTO70zoiioyS1K9uRkC1OgbVW/sMuk+SHI8XI/P7yuMmqIorriy8JVXqQ
         PUUOcU6RbwbBXauZcDiHOGr0whg0qdQbodmHH3+AeAaMIWv8NvvzGv3sW7cN48cxR8Gq
         S1ajjZGbCIL0rxHB+y1mwELo0FY1BgB7IyJOPFnlYxKDqRU2KKA2lARHaG5HKN6OSONr
         Qh/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245542; x=1797850342;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=grlEmUNNOm5Z5g7jCzLLYhlDjWV+0AigwsutBWolM4I=;
        b=spGD+iNhSuWIRGY/qQdfqxBqgUkc/WaTrGVO0qwf3xFto18C0HuBABLp5wgWiDcOXI
         c/Ox54FuqpDMf08+cHsRlI96RQaaJgSiQRDXkLiscV+xyVxXVLPm7KAj3wt++bjtriB3
         lFrSRbrX+ddvLRenODny8lmk4NTL2v9t5lX1lPgYTpEWz6NL/6FQQWZwt/ExlR68KeFN
         0dqRBwfVWKPDjH46yU2oJ8IINyXO2NaGWsYx7s+cEs+c6cPCM/MFOs+63t1xQN1od+9A
         o6NYL+9nAzcfacEFH0QVweFPMxZ6Nd6o2EdUO4hVCUQ+IuR9zVA4Nv6TVvP2JUI+wwgS
         vYtg==
X-Forwarded-Encrypted: i=1; AL+hErHjYArN4KOTNxT52T+Dx5ne9geMzZROWmZF8z1tDcmBy+0wVRMHrBIAXAOMZUmGzCgabt6zZmwhGdddfVZSZc/jF75BIQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFxbMlQqGvZRIk7mA+SAD5Amp18P0b0oLnhvDNuTJlr6C9+onHY
	njjol7p5bos8OvkLGzYsUqUFztLhYQh5+DgS2pMv7TG3SUPvQlyT4DH9
X-Gm-Gg: AZFdTZeEEWIElD6jsbbGFgZyUBkDleUN/GAXIzPAFdfzsmH9KFJL/aCnwmRXl8p90TV
	oDUFZp4sCkYeZmXrHS63maiRZSQh3D0is7VqfKbwmXlv+X4Ir2QSyMfM+LE/7ROhKp4ugaHpIpD
	BRTCrCnRtn6rn2LewvY4XzdkiqjOmTsP1SejxCzQPKTgxdarwl9OTE7gHtYhVhj0mVZI7Pd46j2
	zinZW6HP5dIF2E9XGaUGNMH1VgS4jIXgIj6b25K6dsW5cEr0p03kTMX8RJUVcdLuiJo79pBFawJ
	0W89EA1ho7jz57simFNyeEMwSSY03OVPkR2pMu8h1qFW/47RvYgmJTdhPyI1LFp+lVOJAk8Zqh7
	vgbu0rttUjhYOq9w08iq6N+Nu9vzp1f2Oh5jo0PPR+2PO0+6zvd2gUjmHXjL5vPguCxnzGgKGLX
	sAriiCpAD+nbyl4i0tjVZCf+6qadOOo6tevKX0D1j5yDslPSb7Lmn/4SpoO5d2xlHFWUU9Vltp3
	BI68L9Jk5XIY32o6tXPyZb5TaB0Kr0bMI4yRszxqCIfgWnweF2SQiMkWueT4tgc2Yoe2tlZyh9t
	il7rxojnxzj2AAWZoF0EMdm3zdM7dAo8965JHN7NJYWW6Yjdl+CvKoiFJwdxQqwbWmoYeVaqENp
	HHAK5axwF8JJb87D/rkDWf+a2e6/CvD93KlQu8Q==
X-Received: by 2002:a05:6000:4304:b0:4cb:c4a9:d4ba with SMTP id ffacd0b85a97d-4e55532f296mr10036388f8f.2.1797245542269;
        Mon, 14 Dec 2026 02:52:22 -0800 (PST)
Received: from torre-GIGABYTE-B550-AORUS-ELITE-V2 (212.pool95-21-2.static.orange.es. [95.21.2.212])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209425sm9294925f8f.10.2026.12.14.02.52.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:52:21 -0800 (PST)
From: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>
To: Dave Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>
Cc: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>,
	virtualization@lists.linux.dev,
	spice-devel@lists.freedesktop.org,
	linux-kernel-mentees@lists.linux.dev
Subject: [PATCH v2] drm qxl increase qdev->release_count is missing
Date: Mon, 14 Dec 2026 11:52:03 +0100
Message-ID: <20261214105217.86899-1-megia.oscar@gmail.com>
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

Fixes: 5f6c871fe919 ("drm/qxl: properly free qxl releases")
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

