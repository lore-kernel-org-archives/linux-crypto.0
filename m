Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421333;
	b=iNDRA1RaxEwlAg0Uveq9XCOfVeri+6qgZNloyf2pIY2X6yzeXhFc0CqEDV9nUTZ0qVFJ
	 sRKCcQqNmB7Gvx0hl2iMTbqA87CYMPjI+wjrmnvZrYc+KuPsZB395FhNzmR7w9BxXrmtf
	 F+8bBVTwLbxoBvNe11l7lI+kiDTv6TMQzOx1CsfJAys0pXF8UhpjvhK6bHB81BciKPGiG
	 SGPt3dFiRHF09LpO4gT/s3Tbjh6YiUBDbfuG50IPuVybtOtrIQz9ZwXYGOKRLYNLxW2y+
	 vyW2HyKx0NZROV2xnjCMKzKksZ8p4wkWlvCNJipUo60t+Yq5f+Chnom1ReqGnSTXhPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=VIo2Ty6x4CNnWYViEKt4jnkHPCzH8B4faWA/c/mc12w=;
	b=kgQ5K20Bd0oR3i5xOnBz6qWeNIyHhhUkRX/OV7E8qJbnwJg5OulmomWrOzvF4kzymotG
	 YjQK8whIIwyBc4lGQ0dUBPcS6kYZWnjudHIuNoiYtr0Xk4mymlmrKAMHwooxBS0NtzkXz
	 VyGfx0ji0RS02OMZ/XcTApwUfgmoRCzcoSUQ1tBlxUUVPzRp0CSX0afYK4OokJaNV4S4L
	 ZTQk9N6UvSqB1e0EaE5F7vqBd1O+IZsM6YVmZuLjQ6cRPgIkAyi5lZgf5ZYlZTUQN9fri
	 mvl+ir6kYfeZqfKcDfUv290Tfh0TZq4xRhRFz1+McLv4O1+bciBWMj6gT4u5vL058xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+tKHD0Z;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE2E6606A322
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 11:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE2E6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+tKHD0Z
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so1269553a91.0
        for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 03:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797421332; x=1798026132; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VIo2Ty6x4CNnWYViEKt4jnkHPCzH8B4faWA/c/mc12w=;
        b=C+tKHD0ZWK68Vj0LSbbYbmK0M1CSZtSjD23GFAFZU2bPKE3K2jnBX/ZNLaalw4a+Vp
         7TpHw7UIWHwIagShdfrS3k60HSFm7ouM8fcZ735DFp7X/ygGv+uuBX36cyo80OBuAmfn
         LM0/aqwn38872Dd3lpYtv5ztu2GGdFymbfUxDFNnUIDZQKm6Gbs3yyb0miy2mll9ohCL
         evelVzgkq8nWWOqrnug/XsUDYhiHKwVY/64SWnDGY1Nt7QOvCIX//yLMVJvTISRvstBQ
         lLLqzE6CtIbvBJZVBUKpTmlzLSoUnUc47oamRDbj0P2YlIv8itw2E0QSKSeWZCJjHIsg
         PzsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421332; x=1798026132;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VIo2Ty6x4CNnWYViEKt4jnkHPCzH8B4faWA/c/mc12w=;
        b=NcFL0QxJnILY0liJpseEnhKpSaKCsQZhZ2GUVhVBK43antH5/qCQTUDcKs5HhFfGqn
         /iI91j3nfwlSbQEqRDaK31tEu0JhxWRurMho7D2zrGGgYzk84rJCe7AGSRgCa+547/oW
         WU1Bxs3YnBR0+mSctXWDxvd0p9IraO679Htq/albA8uTup4hOqRsrzNZOaooh/A8qPO5
         PDcOtkOyb44CdZbLG1AgaGQZ3YLXLW+Cy9ma8/4SRiA3KaMqys+m2tzULikT++Kc/tab
         qQTfpSG9SJhyWkGHojEJySq/wHzfOgpBL4Pm6xpmFbrbqOCtS/e0d3wYWDxU6mURSA37
         AboA==
X-Gm-Message-State: AB4q+uEo6wnZExR8lvgGCEeCwKeXvxoZ0aUrl0vegNyCBBAH0yS1chlx
	al0qaCJdGa/el/A7gBgbOauElLe64AApNl5kFE6vyrzNdB+dr5CrdqXF
X-Gm-Gg: AZFdTZeBE3YKsuwZLD5ZHte8lsGWutChfgdgsenrMo3DtA3/bYwyLtuXkF1GFT0A8Lw
	LJhr/Rpd6Bw2fO8LY6OzahXdx6GwuoP3hzJZHwEcxs2kR/6clBYBvHolNKRTKE48XQnENg6sXiW
	3NhLUSP9vxRTFBjpbXZtTfAuRkoaTbPFSIYIvQiDIvIK8EtzzTesmCuFwj0Tp3GgPw8HxnQJ3QB
	RCcGj8Jk2tE8shLHlcJ3kZhEL2eRWv2e598f7WFXcnCJsDukGRaTmCP/t52I3jrSNUydmBogreT
	ZHxTgvVix98gdVhxY+H7Nn3zsnQC/5TZXDTo4Sx7GyopfdSGoNjpoQsVcUoIhom+RxJNv1E8Eq1
	HhaLuHIcidhdivkg4dPjuAY43nL7E2B+PXOV2Uzm5Wg224iFV8PIgy9sEqUrl2WNU2Q0GrPFm8t
	c3N6SiUeT6m/UCBSLyjjGd+Hygg9lJtMSXX4rb0Y9eJ2cBQAU0gz16UTlxzIgDxNlu1T6YbiJP7
	PO+/WwapvARuZ5+e9a8xeVzVWskK3E7AA9hkrxe/4QyuW9IDoRR8TksFm4yx4g+EFihINwVeV7m
	bhjLsmmRi/CihHggnGRrHtfpXsK+T/3fTWQWaBCq+V8GzCmWlNTwTckfCuzxL50kfowDSgQduB4
	d/BIyAQW5fX9v8a/uXSDpNTANE6L08WLbAGLi3JdTDdE=
X-Received: by 2002:a17:90b:2544:b0:3b3:b417:607d with SMTP id 98e67ed59e1d1-3b94602e684mr2363446a91.18.1797421331924;
        Wed, 16 Dec 2026 03:42:11 -0800 (PST)
Received: from ?IPV6:2001:fb1:d9:ff42:b9fb:663b:514f:bfcf? ([2001:fb1:d9:ff42:b9fb:663b:514f:bfcf])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d7715sm9715067a91.3.2026.12.16.03.42.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:42:11 -0800 (PST)
Message-ID: <6e266823-66ea-4f9f-b6af-1c3cef0c36c2@gmail.com>
Date: Wed, 16 Dec 2026 18:42:06 +0700
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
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
