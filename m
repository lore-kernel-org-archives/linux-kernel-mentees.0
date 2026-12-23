Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005404;
	b=DbleKrLdgCD3jzlGVAejp3sw76BLLKiV7u0rRqv8CBpCm5Jv49lgJ2H+9VfXUM5WJt9t
	 lvtgd8m704rBE0+JBMMNRAu+teJxFKkbcba38MvIdRTIsX76x/JbMkod8ZKrKfjk/hiJ/
	 ayajPTdAY4WyMq4IIRQdo1r+6FkvH+janqpdLyczQ7dCLeguln8VCX0FIyucWzAIT2dq4
	 WQbZOM17ea9nq7+V0VkT+mSKg+HRLEBN+5n3lw/ofWImLrT6l65tilaeUrJNRwGl34S7i
	 04C12twwfpnTU/SdRP7qR6xmsZWfWLY0DtJkZqAeZtGJhokA+fGJLJbNrtPpQMbKNVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Cvlgc50MwJPU0qw6qYy8V326HTiAsQsh78Ucji/19wQ=;
	b=s7rzO/tJ8XtjLNul2ogJjRHpk9afGRjOYlPtcBQqzLc4iZpoCBzOeS1iU12guTyG3WbY
	 RVSNeXYM7jxTDf4f3i6gjMWqsUSyG9W4BJlaqwP/ZdJGuNUO6pQIP/1EiTmjyKJFtA0B/
	 K4GMYS14lfa2gzFjvBtcxKU3mPEvHkDn+j6f2/lP+fOLn7G4WUwSmjDWNYvR/LMgOkLLa
	 vBVyIkNdj8SQnb6AI3UNKkzvEEZZgsum4tsW7YO+15hLcUqv/Qq0yENGFQQ4JhIhhIMPe
	 +mxLdBO5C7gJZ+zB5SYsrNALUsyyyrpqS+gys2J/6KUllOI60UypGQbJK9X9/zuOFMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v0Wx7TiO;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D253F606A333
	for <linux-kernel-mentees@lists.linux.dev>; Wed, 23 Dec 2026 05:56:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D253F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v0Wx7TiO
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so13654065e9.1
        for <linux-kernel-mentees@lists.linux.dev>; Tue, 22 Dec 2026 21:56:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005402; x=1798610202; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cvlgc50MwJPU0qw6qYy8V326HTiAsQsh78Ucji/19wQ=;
        b=v0Wx7TiO2lVV7Kk163PK89MB8yGt+7Y1lSgAmaQ1GJkoNChrnHfDrHW5azInPRlgqo
         4t6qpzYI/4ZhAfJGkvZuFbFph+F8rRc5wsB7GC/jnxikbiUzJaefA1kUvRXaCN4Vv4BR
         sespeTj4UBbx1rdj7zSrsAVlAbIHzx/weRLTwxidPgqGRT+1Gcxm/yB5Nb1a8rrH7hlg
         sK+Trsu6OSe46zGJ/2zLoBT6kIW7QKqUa5x7NYHkOexeagG40HGzBpbkGc2o7fN7O2k8
         +hRvLUoAhcQjsY4Fuvr8KIBplTmZuU+9PzHYEP36QXbCDOoFmKxR5zqIl4kgKvM4lki0
         cPxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005402; x=1798610202;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Cvlgc50MwJPU0qw6qYy8V326HTiAsQsh78Ucji/19wQ=;
        b=hS3GvQfvMeMn1o9OJsKPR560xk8fsjkxwvh9Pb0d6h+Zto8CspEBskPXwGL6+DATfa
         bDWF5br35kBX4spobL74oDiNNi9lHK//rPk+HBvKKJ3IeDxzPFd6HGGgTSHSm73pR7hL
         LyIb4oJmpX1ZRVOkqIQyoGeZ6NC8pfuxTl9z6T/8qYOAgiQ6rqblQzb2d4lUVQBmMjxC
         LqOIfL776sCPMtWU/c7jh+nkdEtvf4KdyRp5jgFmV1w87Vn49tunKEdmIYZoKELe9hAO
         OtyQNwmNPNKQ2Yx3ne05+RjNPmwrUt599yy5LtFBFR3DwfLgZX+VTwrdtoCSCMxKvLt6
         /lOQ==
X-Forwarded-Encrypted: i=1; AL+hErHUzlgCXJN1YxLvBEPhjIUUX3Lu0kGrr8eXlY4vAy9zv8gkO62F1yCeJOesrokZN6yb6tCZ0SIgY9qRseoh4VBtn4mA0w==@lists.linux.dev
X-Gm-Message-State: AB4q+uEYwM4py9bCZ6bMyElj0BbeQgr6z7CPiTDZDbY+NiNTWTxo61vR
	zqM/q9ygP8YceSi6k9/HB+zCD8vuR4JUp3S1cnx4ErgIzXr9MQLGaF/k
X-Gm-Gg: AZFdTZelGDJyC03yuJmW8L9df4IVOYYo6bwBWM7wyjsYTFpOX50kvoo7F0X8VR54ojT
	Edv9cizT4aBomNO7kED5qjFxr2lg/7enitHi0mmzZjn2eiAhF6SoHLkpYRzokVGrtyG4ophc5aG
	IgS+6swDXZliouyBaEb48N8VVjuE32TPKNwtylHE49rKodP0J1pzEEVqqISq1F7nJTynjyavdBr
	hez6lEZ6ZmeOD/JZRZJJkiA1OhAudU50EccODLadpMybQM8t0fI23L+Ue9FtnxQreG9Kxi5aeXP
	OJjPAWBsGh7qHIZLrq6sXbGC+ZSpzASO85Z2varjKVtX59rt+JEvb4AKx/YVfoZ+M+abuHo77/4
	Lfjr9bTUgTI6tEE3NrhD747NuwGdcLslx066ftOAB5Knw4X9NZc5LCeJ9yE3+sEAqmB5oIIxOIM
	P59T6grsptheIgRB5PQuMA9Ur0v75Z3seKiB0g4bE9ZFMTyt3uzqnRqNb4iOsy24FwZswpZHskG
	huo8Ac0qef/KUZ83tP26JvR6M7i029qjugJjJg4GlTFia6GYprcaGoz/hxsozMwAYV/9suAdIEH
	A3eaDYunR9bqp4w7QVHsu/LYHvhrxwjIwtJ47rIFTVM6LmoUAb0OKovFq6H6/pRSH1EWIqxPy8t
	ZiwMwl50QLVpjCOEyjMA2y+jSWoTK4NQOXbkRzQ==
X-Received: by 2002:a05:600c:45c3:b0:4bd:ab80:92f5 with SMTP id 5b1f17b1804b1-4bdcf8aa30bmr77288085e9.15.1798005402061;
        Tue, 22 Dec 2026 21:56:42 -0800 (PST)
Received: from torre-GIGABYTE-B550-AORUS-ELITE-V2 (212.pool95-21-2.static.orange.es. [95.21.2.212])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46fbcbdsm161535605e9.4.2026.12.22.21.56.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:56:41 -0800 (PST)
From: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>
To: Dave Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>
Cc: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>,
	virtualization@lists.linux.dev,
	spice-devel@lists.freedesktop.org,
	linux-kernel-mentees@lists.linux.dev
Subject: [PATCH v3 0/1] drm/qxl: fix lost release ring notification in garbage collection
Date: Wed, 23 Dec 2026 06:55:53 +0100
Message-ID: <20261223055621.431448-1-megia.oscar@gmail.com>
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
previous qxl bug that prevents you from doing anything in the WM
showing different bugs.

After fixing that bug, following an overload of the X terminals,
the system would freeze after a few seconds, displaying the message:
"[TTM] Buffer eviction failed" approximately every 15 seconds.

Before, I created patch for same issue, but different approach (ping
every 100ms to call qxl_queue_garbage_collect()). I investigate deeply
and find root cause.

I created this patch with the help of the AI claude Sonnet 5.5 and
Qwen4 35B-A3B local.

Link: https://lore.kernel.org/virtualization/20261122151629.223013-1-megia.oscar@gmail.com/

Óscar Megía López (1):
  drm/qxl: fix lost release ring notification in garbage collection

 drivers/gpu/drm/qxl/qxl_cmd.c | 9 +++++++++
 1 file changed, 9 insertions(+)

-- 
2.56.1

