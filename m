Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835659;
	b=hsr4B4Df4yutoTXnGozRujS1Zr3nldSH3mscx4bxucV3tP2oVNTwAGeuM54rPIZYn8Ga
	 4Fm14D2ix1oM/k7jvGGEG8qEHcHDgcxQDk6nYsyx57JIAox1QfOoKEdBWqZ+nTmQfWjV1
	 rrwB4BkyZPdi3Rdcp0v6PMG9j2XzDamR1ocQpGY50EEibfSTHA0jVbQ2XSIQXba1eQ8hN
	 KLTWJR6MV//vHI42T0+ds58LmM3p/jr40ogRwp7bgOiFzI2swnUJN/vEtFdir1tbm8bMJ
	 Y0pCUlvqtrsIg3IS3YF9rRtQ9PzC3/WRhd3/YuKwW3yvzQSgLIykdxVCf6YiEKi8CCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O/TBApe+wRI4XuEEwI/jM7YkdTAydGoDr9GZZbtOJkA=;
	b=BW7bWlybSzwn8kX5drhPlh9fcsKbRNwWmYFfkqmaUKaL5SBieczG0Zx97WJcaSeolWRo
	 VTvp5bYm0IlBdiO/gKRfw+KlXVo/u3wQcLGcw97XD+aEjd3aUt8FVAvk+5PubQQZiCQoX
	 Dqy8kTWQJ0fcBkWdbwn36vyjk7wtJkiuIl3bSs2RBqPj9jJc4BUEPMwzPpzeG3bLk745Y
	 HskejqI+W1jOwMWg2xC4VlK95jejDP7CIUiaa1UQuG2yU68ZQJoLTaa/UtFhQHObcCsrz
	 ZJRZd2jUsUjcUS7IeCDJhZI+mdWhrF62SOxX9vfFIK+Qvl6L7OxznelHyTuB+Ih47rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XVCC9cA8;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E9E606A68A
	for <linux-kernel-mentees@lists.linux.dev>; Wed,  9 Dec 2026 17:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76E9E606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XVCC9cA8
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso541299a91.3
        for <linux-kernel-mentees@lists.linux.dev>; Wed, 09 Dec 2026 09:00:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796835658; x=1797440458; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O/TBApe+wRI4XuEEwI/jM7YkdTAydGoDr9GZZbtOJkA=;
        b=XVCC9cA8ARzuoeZa4gdnWwnYZicuM6YF8AKYOn6RPiSpc4UYXqAPZ8QLl5Y9leKUtH
         8yZeFS0Y1bMjty3/RPe+roc+x4/lZ7xIsf04Nz0eI2lW0bq5dUoJHnsVbyQurBeNAXpr
         3pGhL1lENZJb7XUuQu3psOIXId8QN8MFv7wXD470NSU48dH8IOfkPuSKTftwFfYHWbca
         Yx78qjg/Pdeszw0AeFbi5SJtuoHGM+fJMVQai1u+8b++yHW0AkK6IXSFxreABqP1K1WU
         Yht+SkpfiJ3inWIkqupc+ujO5iftPv9N4mUtpZg523wvTKQuNTFKzEwthMG6BvJCcRek
         8qoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835658; x=1797440458;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O/TBApe+wRI4XuEEwI/jM7YkdTAydGoDr9GZZbtOJkA=;
        b=faixmonMcKq9Xo2+oYEM22t5gLh30PTuSoGHaxjDXl+gIuPR1PW6IPsj4VleLgi+PH
         jC4Yc1tYlOxpjMbFeS1USboXLRiJdBHRaoiFdG7yqu2UIGmfPj1e+L0RxNwUg5EO5ZvE
         p+jHQYvRkvNVqEGZsV7Rhwn85NIgFyyJ5LxWJBm81iVmrigB+pVOcHGRJX2BErpvpboX
         M39ZkjLWg4VRrsmvzBNGi16Bxqchnujqp9sxWzRZpuyKnCPOfh/YcuM93UY2cb4cUWA2
         XMAhyW5NIs6Mg0jLg5jwsvlxj4pLlHoMlFLhuww09rrcyahEA8ZLSaePbGbu8RdxQHRe
         fFYw==
X-Forwarded-Encrypted: i=1; AL+hErHzC/NJrLAvygcy5DkeXccdDAUgkZaLVcQYf3VsGZkgqJlbYPB5S6epCYr2HWDmeBvi0YsGqRu/EUR/Cy5ja0+VVkj6pw==@lists.linux.dev
X-Gm-Message-State: AB4q+uE0OxjYW6FwW2FMNVMnKr6rpStZCRgOl8Wfd7rqgt3+AYz7kfTe
	5O3TegqRazs5QYysHpHNdnY3N1xsH3mHkUbpauXQIByrAPCVIIOkv/W6
X-Gm-Gg: AZFdTZd4CaFMSJQdptlOdMLtHay+kt1yLUJz4ULKHM7Mwg9b0sB3tRfMDZXCOJOR0sN
	X/yBR/1ldtBflJ61itN3VVJS7ATPyW94b/dZrzqm0KKhbFbUcVTwf89XrYrNKkX534U90VlMfT0
	rctgw9jElRPjP6H3TOYAFuRf7ksnce9VdywYHqiXDTvlq4FHH9+96jnhl2zVEjB6YfG4Aev4z+q
	slojN/RohG2+wBx6EwuGJL/0DWg0bfsCm/p2N+TtU6y+Yx3Xwwm9zxozIz35JsG6ikHiulI41ZW
	AGZXnS/f9vUZ1ha2AtlJKi8YJ1LaeMsnR2PYr5QzJaHLfIQ5Y6JIsRUy6s+oRUFzuLBbZykxNVq
	GvNxtoXo05HuK9RseJXRRpQJt19StRy9xvRDjnFOVvW6v/+HdN8F16fuOmXMh3Z+Xs0Bttvihnh
	eQvRhGrD5Iz1KxkFQ3hpGw1cUPRCfoSFnVbTn3segnSLMIJq58UUzFRIamjEF8k8y09/6k2/LBw
	fIbqpRI3SYweaIPbpU3S0BAqsq7BPfAYzoaR5+g2FpuBvNvCambW7MYOkiZC2KtYLDhXrSt72P8
	JOJ8xkVbdOIDZPpEXTCRF27vTyufcw==
X-Received: by 2002:a17:90b:57ed:b0:3b4:409:f173 with SMTP id 98e67ed59e1d1-3b86f0efd8cmr3743133a91.5.1796835656858;
        Wed, 09 Dec 2026 09:00:56 -0800 (PST)
Received: from mo-topc ([2001:fb1:da:b0b9:4c8b:9e70:e402:9f6b])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d297c9fsm49991a91.15.2026.12.09.09.00.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:00:56 -0800 (PST)
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
To: clabbe.montjoie@gmail.com,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org
Cc: linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-kernel-mentees@lists.linux.dev,
	shuah@kernel.org,
	skhan@linuxfoundation.org,
	me@brighamcampbell.com,
	jkoolstra@xs4all.nl,
	woradorn.laon@gmail.com
Subject: [PATCH] crypto: sun8i-ce - fix comments for struct ce_variant
Date: Wed,  9 Dec 2026 23:59:42 +0700
Message-ID: <20261209165942.245898-1-woradorn.laon@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Update the document block for struct ce_variant to match the current
struct definition.

Signed-off-by: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
---
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
index 468d99bf5bf6..2404f5c9b106 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
@@ -127,10 +127,11 @@ struct ce_clock {
  * @op_mode:	list of supported block modes
  * @cipher_t_dlen_in_bytes:	Does the request size for cipher is in
  *				bytes or words
- * @hash_t_dlen_in_bytes:	Does the request size for hash is in
+ * @hash_t_dlen_in_bits:	Does the request size for hash is in
  *				bits or words
  * @trng_t_dlen_in_bytes:	Does the request size for TRNG is in
  *				bytes or words
+ * @needs_word_addresses:	Does the hardware use 34-bit addresses
  * @ce_clks:	list of clocks needed by this variant
  * @esr:	The type of error register
  * @trng:	The CE_ALG_XXX value for the TRNG
-- 
2.53.0

