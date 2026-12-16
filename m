Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421333;
	b=4/EgbHNBR9wsCif7URWN/7FZt25p9YZ9XlU9dmzS6vh03tVqheYfCjL9081NBxuO8JF7
	 f9c7HthNTPlY3nZA/dqjOxv3dB+56Hc9wuXdL20dZjLkSH8rPvEyvS91+E7Xq6BwQQAwj
	 SuUv3t5ZeOp78fohBeVCE1sIW3lpKXx2HwacZb7dJLlsQMKwFKnEPveceC8/mUqXm5aDX
	 Fc7qlvGyT9KwvRBSLw4CCg6hcTjDSziWsMpBZTi2HQPVPhEjqVrqVlTMIKVl8vVFft3Sg
	 q5RLGxR8aL3N3PoeYaVLd8AOloQb1qyka7xz+NHWK9G3GAFnDOqv7556WOdQbN1pd7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VIo2Ty6x4CNnWYViEKt4jnkHPCzH8B4faWA/c/mc12w=;
	b=AHFMFO2T2KZXUH9z0G4w6VZrSYHDDdakPvu0cD7McJlJyC2jjuz6nQUBxlvRDxpjiGTo
	 BxfL3PDJ2/tj6+SI7IDjPnK4fXsuCQveUuejisO2wioboUdRkbZVM3bicst72r/vyqzgP
	 uhLhupMrxUG/X+UBfIK9QgosyBYa8uLMv2qk78nEO8GFXmv+kYq1GHXOXVHrBm321juqN
	 U/KSjxFlaJK9y9/M3slWK6MBl+TrxC7XZwcCovGs3TpeL3u60v6UMDdWdfWhliAgqq2yX
	 HcEsHLD78kO368lakfkHToja0LgLSkJHvKZDhxZfr/IKRGmRw3VjYwRL5tI48H8J01g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RBH2OSix;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4707606A31D
	for <linux-kernel-mentees@lists.linux.dev>; Wed, 16 Dec 2026 11:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4707606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RBH2OSix
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso1165137a91.2
        for <linux-kernel-mentees@lists.linux.dev>; Wed, 16 Dec 2026 03:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797421332; x=1798026132; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VIo2Ty6x4CNnWYViEKt4jnkHPCzH8B4faWA/c/mc12w=;
        b=RBH2OSixodLeNGjM7seYQjfoXcugYUU0UAjxe4gdXKTl/odpsqpPFi+a8HorBIAiwU
         3Afvoc8wG0D3Fr7RfiGO9L0Zr5i8qqdlZW7c/Iu30HGFckdefOq6ABjAZ7rsvs/z2Br6
         yQF8O4udHHFZsf2vaHoy4oGGSETtjlGsOYwZCzL9Hdi3YG5Hx2uiQa+bc1Vdp5WhsS3a
         WJtGbPyfjkYIFuTXW0O3GUs+j53mtffHeuMWaga5DN0KdwjfoQVVqafV5U4937szKBqM
         h7GBtzScUE2Aukge+xz+ASSBgrNh/XGKD/AVd+UIFst1n8mVQdJLyrNYETOxDylgjcQz
         VqaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421332; x=1798026132;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VIo2Ty6x4CNnWYViEKt4jnkHPCzH8B4faWA/c/mc12w=;
        b=f+DqEYn1zTywWG3Eq373XRxPwohFfRts/30Gna3SSaWjQi3bx7KnsjFCeMCMRqrnGB
         gd+n+8DeJPO11jZNOD47Dkn4JHT5r/FSIxGW7lxBXdxwkKPj34/EPbUp8e9p2l+Lcb0W
         T+JgKAiMqMKCY/l2lcZXWcYrFC9nUANa33uJJX0kTShaTmzgVjho4gV9VzooFiuNeq12
         iTBS/46bNFvLZErS2qNjacCehfwhuolbGsK1hJY24xFMCmwiBTRYiE53mC+Kb0X1CIJ8
         pwqGPVPTU/sZeaYQZ4QVZWDeflzUgxDNW4ck++zMh9PLuzSEKr7RVR0Q4qxH5j5eyfev
         OdKg==
X-Forwarded-Encrypted: i=1; AL+hErEu8Q7CZVCWxWwdc4WfyBsC9KlQlnSyKXDwFqXjCgUObSQyYa3UYbQRlXtuOZbAWvvCAKqvjaSjTsqMbXcZZOMmuFxS4Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uGJHHfQn1+1UJMlTTg0teFM8pzTDIVtCsYlQgSkrf9bjWakqiaL
	IS8BkJW1iaR+ZKiZeDj1gOGrKjd2v7eeCFVjLhPxoKNAPYSlMYeFl6eQ
X-Gm-Gg: AZFdTZc9QkKLTVyGEcWlsQchQU/SqwxjorI7OuikVTMpF4+6d7QMJL8mWrU/Q1KuO/N
	rLxis9xOXccchcDvsBKvzw57JAmBRd2SPV2Li58HyJb6GG/7XFmiIxFWCIjQ+ryASc8uzonY86x
	PGnvgM5snBCn7QoZ8PBp1V+az+50aZ4ihkFBLp0JrzlRLM19v0hVk0PEpsS+lfj8ezQjfGYLuVT
	i6h4qBJJbDfLrM/10OuJ6UPwmAmA+PViE+XpBIpWM0Nfk065HwKtgRHeg/ZefyLKg3Gk/cxhi70
	oe+B3c/u2GjrLMzcCR4nicR4JsJO0LKjKnqlIZVEEtnDSyxvW8a3LdUynUpJ4m4mg1dDXyXMd/b
	64F3qdzJhz8ZZpZENEyEuZRof5z+NMm/HUksiRMLZA2A+z4UGVgSMsN4qvUvJEEsML70y33caLN
	Vs3zgvUWOl0biyRmg3orF75vyKC+3LXxMAmOasMUaWcyDUswwiYCR4p/ar0fs5iv0EFvCWIx7ZN
	OFOsQ7ChK7QJh8I8w6Obx2BIiWYlybE8xGeqlY+dVopZ/DKPsH9pIlluLshCeo4QnWgv43MgkrH
	QEpTl3H+uAmyoUcPMgfogUsp4kvfX9wPTIJQI/fTGWXbgtlNOFTA4dwTRayHyBnVhgFtgWEJ2JZ
	VRdxdo/h20C+O8gMOWTW1P/98cZkB5LyWup/HP4Er+LQ=
X-Received: by 2002:a17:90b:2544:b0:3b3:b417:607d with SMTP id 98e67ed59e1d1-3b94602e684mr2363446a91.18.1797421331924;
        Wed, 16 Dec 2026 03:42:11 -0800 (PST)
Received: from ?IPV6:2001:fb1:d9:ff42:b9fb:663b:514f:bfcf? ([2001:fb1:d9:ff42:b9fb:663b:514f:bfcf])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d7715sm9715067a91.3.2026.12.16.03.42.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:42:11 -0800 (PST)
Message-ID: <6e266823-66ea-4f9f-b6af-1c3cef0c36c2@gmail.com>
Date: Wed, 16 Dec 2026 18:42:06 +0700
X-Mailing-List: linux-kernel-mentees@lists.linux.dev
List-Id: <linux-kernel-mentees.lists.linux.dev>
List-Post: <mailto:linux-kernel-mentees@lists.linux.dev>
List-Help: <mailto:linux-kernel-mentees+help@lists.linux.dev>
List-Subscribe: <mailto:linux-kernel-mentees+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-kernel-mentees+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-kernel-mentees+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] crypto: sun8i-ce - fix comments for struct ce_variant
To: clabbe.montjoie@gmail.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, wens@kernel.org, jernej.skrabec@gmail.com,
 samuel@sholland.org
Cc: linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
 linux-kernel-mentees@lists.linux.dev, shuah@kernel.org,
 skhan@linuxfoundation.org, me@brighamcampbell.com, jkoolstra@xs4all.nl
References: <20261209165942.245898-1-woradorn.laon@gmail.com>
Content-Language: en-US
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
In-Reply-To: <20261209165942.245898-1-woradorn.laon@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 9/12/2569 BE 23:59, Woradorn Laodhanadhaworn wrote:
> Update the document block for struct ce_variant to match the current
> struct definition.
> 
> Signed-off-by: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
> ---
>  drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
> index 468d99bf5bf6..2404f5c9b106 100644
> --- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
> +++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
> @@ -127,10 +127,11 @@ struct ce_clock {
>   * @op_mode:	list of supported block modes
>   * @cipher_t_dlen_in_bytes:	Does the request size for cipher is in
>   *				bytes or words
> - * @hash_t_dlen_in_bytes:	Does the request size for hash is in
> + * @hash_t_dlen_in_bits:	Does the request size for hash is in
>   *				bits or words
>   * @trng_t_dlen_in_bytes:	Does the request size for TRNG is in
>   *				bytes or words
> + * @needs_word_addresses:	Does the hardware use 34-bit addresses
>   * @ce_clks:	list of clocks needed by this variant
>   * @esr:	The type of error register
>   * @trng:	The CE_ALG_XXX value for the TRNG

Please drop this patch. It is superseded by 
https://lore.kernel.org/linux-sunxi/20261216-hmac-v1-0-c8228105579b@gmail.com/T/#t
