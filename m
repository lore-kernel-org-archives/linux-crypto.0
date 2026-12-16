Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429615;
	b=T77RW8PmFXdPd1QAKvTo3GDC1v1iN7wHvr058AtDfnipGYja3JGxfVNpp6KkqPvrQDUw
	 /obuA6KmEKmnjuAZGBag3tnNR3nQDWcqC6lRQ2uoMakvWGeES7R5hxoWsuK7QDhaFR5k2
	 6y45UgJtgjuCAuEgN1BhyXKz7zBmPe+Mt0MCIXlFD6E93nQqhn//MEsCoxcbDDYc3Mjms
	 hDdEtCZc+2WYja0XSvtyT64nd62ajcHJBCwewgJhk4yDOttm1lIDWZK0LaN2kQQ+pdR49
	 BUtJPT3zUONpd/IrSYOr0Q3gq7NT8yE+B+oVcHljqzRIY0JQGUeKxKWQOhP1e7/BwLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=I1WV40t32LP/8bIoUsQNIKtjF4V+KvOo52F+Rqr5Rxk=;
	b=wSLPJtonDUGcrvd+GrtUc+nlvQTzpQIe2oYeftXrFnV0IrVG4KSZ7+uyX2H5vbCL78hC
	 zmB2nNTGyaJBy+sxkpVpF4vgpF+eun1aGpjT+OLBXexT4uAWvz9k5WkCpmjdjtY/Cfag3
	 zbEjNQvxgxqFn7ilCOfNTiDwA8+aY8XIZxi/8HmF/FVG2W1UgiMC5EHniUGmQaL3oRQtQ
	 X8ta4cILez/c4jd9JBTrulwEzjVhxg6loGw5fZe4B7HfjbzvNw6JLha5PaODLdjy0erre
	 vGH5lyi5FmsnaG5eM27gCW27rTPOBDSawezu8MYo5DfGG7sNTpFU6v+hfdWZ0QvRs8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MICZL5sN;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95CD2606A31D
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 14:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95CD2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MICZL5sN
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so983968a91.1
        for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 06:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429614; x=1798034414; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I1WV40t32LP/8bIoUsQNIKtjF4V+KvOo52F+Rqr5Rxk=;
        b=MICZL5sNFcGxGblKZDN4Y55wepMDcKJMSCdBq8W1wR8mtgsOLD8Me1dyGkBRCnY8ZK
         3xljWBkcx7Ick1wLF6pW8FIywjWBcZnYBK77Ks2TsqXb0B7CZbXUsfNDUlQUrcAJ0nvf
         DKGVwXQfVWEAat8rZPxwRGiFGeqEwmvHRN4XivzHHaGY2ROVQdeKHF81r5V/pbQ58OAL
         g0azcxqqsi9EbCoGEchr4kb/PHeoYg4BaVxBqx5HlVX8TsL16mMFr2pyyN60cmA1hGnJ
         a62xkThmknOHNnRMRpdFtOiFtQ7IF5vHYtAOfFGUoXBvH44QACnkTrhtIpdxBH+Omv+f
         6XQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429614; x=1798034414;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I1WV40t32LP/8bIoUsQNIKtjF4V+KvOo52F+Rqr5Rxk=;
        b=0X+FFHw/RN1uQ4j1JJW9ZPQW2qRvhEIi0WlJzTpuE+JVrqLHbadOF0AlDJEmOba1W6
         ppxu9yQZgunluc3geDB+xA8LjTsGQLAfqkc2tqxfJM+TUrLR/uVdExGuIJIAow/5p9Zg
         X8Ru2CLTIBYK5QV45QcwJJQqk9FoTPDr2M+UFtdJwYD1bTKK1OtAj1+bW5XD50J/NNd7
         GxhEpv8wgIP/XGmlF/HnIFix5yh2CBYWSHYbkC3MpWjnLWbFQsGJf7dZCSJTm8gl2Hme
         STSJO2/gG4UDVi6YKvPbkCj3II8deVGU3Cx3iPZmY1V0PxtNVBHU7WCjoc1daeRK7zE8
         l0fw==
X-Forwarded-Encrypted: i=1; AL+hErEQ0twg0WEDiOpm1L8kIETWqRtIwn2y6w1t0BhKsTg1tLmrMn8CUoX4YrzlFMhzS/slCtPKQxJgchp8Jwo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQMVnbTHxw1blZZdwuHpj1gikdDTKWfvsstg0aAL8TfxCP37Ea
	VNGNIqrZO5VNOSO0OAW15tYSr3ISammEehe3TRwySo6hRDhtWX2DnHQN
X-Gm-Gg: AZFdTZfuMi9xr3sQI58s/Gp7llv0L/k1J2UgCoFLY9CCPoG+Xps9lstpUKhKtPQkC3S
	Goi849kJyPmgQVnNTE1yjjFONuYNt+iA8Go1zLuC4Tbea1f5JUBbxmziWYvs7PrdkLxGdhiQauz
	OUSUv8CrNVxF0rrXWdwjYBPIOCWCuhZSQT2+9jTR7jEw1bwhfqQXM98N/knrBzWj1SYBCJLDHn4
	X065rd4jIGOMwyuBTWoH6xSxAFHEZ+2sP+UEuRTQoyRAm4NSpusmVO9mUoKUjLS/Ac+vwjZIpcR
	nXLZVZyAUwFHc5cZ+W4u2EvMRo4htmchW7SikFrdCW8OPo7OCh/GKi5UXm3e9uUEbWevv8JAW/x
	78ZvTWyRjkisCCsc9B25N0qDhTgqpflu16RI80A1Hf3jzPfPJtx1DcYt1RthbK8xbqXYjMqm8UD
	8F7Z9UkDqWATut60HwcYlGRQKwHhR/w5R7Av02IaOIsMZ3ukuIYrP7evxy/lFE9TBCPXnCLH7XQ
	7B10uT9VCKnflq7ksi4dIn1wEq9DYxhOkgDbAYlVw9vvm1y/mgmmpWMvznoZJfinsDlWS7rJKBj
	/Hx6FS2Vg+maWs5h2w6vm6Ooe/X+gJUopaKlrRMAkNNBzUJThvJOBQ==
X-Received: by 2002:a17:90b:2749:b0:3b7:e592:979a with SMTP id 98e67ed59e1d1-3b945e5732cmr2354411a91.8.1797429613742;
        Wed, 16 Dec 2026 06:00:13 -0800 (PST)
Received: from raiz ([103.219.206.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b951712b8esm3826861a91.1.2026.12.16.06.00.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:00:12 -0800 (PST)
Date: Wed, 16 Dec 2026 19:30:06 +0530
From: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
To: Jianyue Wu <wujianyue000@gmail.com>
Cc: terrelln@fb.com, dsterba@suse.de, herbert@gondor.apana.org.au,
	davem@davemloft.net, linux-crypto@vger.kernel.org
Subject: Re: [PATCH 2/2] crypto: zstd - Fail on incomplete compressed input
Message-ID: <ayKZZmk_SDR3gIVJ@raiz>
References: <20261215064546.17004-1-raizudeen.kerneldev@gmail.com>
 <20261215064546.17004-2-raizudeen.kerneldev@gmail.com>
 <20261216004354.11921-1-wujianyue000@gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216004354.11921-1-wujianyue000@gmail.com>

On Wed, Dec 16, 2026 at 08:43:54AM +0800, Jianyue Wu wrote:
> Hi Mohamad,
> 
> A few notes on this patch and the surrounding streaming loop in
> zstd_decompress():
> 
> 1. Unbalanced acomp_walk mappings on error exits in zstd_decompress():
>    Both error exits in the streaming loop skip releasing active walk
>    mappings (unlike the !ctx->dctx check right above them):
> 
>    - On `if (!dcur)`, `acomp_walk_next_src()` has already mapped src,
>      so exiting directly to `out` leaks `acomp_walk_done_src(&walk, 0)`.
>    - On `if (ZSTD_isError(pending_bytes))`, both dst and src are mapped
>      and must be released in reverse map order (`acomp_walk_done_dst`
>      then `acomp_walk_done_src`) before `goto out`.
> 
>    This violates kmap_local LIFO nesting on CONFIG_HIGHMEM.
> 
> 2. Spurious -ENOSPC on trailing frame bytes when dst is exact-sized:
>    If the last byte(s) of a valid frame (e.g. a trailing byte or frame
>    checksum) sit in a subsequent src scatterlist segment after dst is
>    already full (`dcur == 0`), checking `if (!dcur)` before calling
>    zstd_decompress_stream() returns -ENOSPC prematurely. Passing an
>    empty outbuf (dst = NULL, size = 0) when `dcur == 0` and returning
>    -ENOSPC only when zstd_decompress_stream() makes no input progress
>    avoids this, similar to commit 6d89f743e57c ("crypto: deflate - fix
>    spurious -ENOSPC").
> 
> Jianyue

Hi Jianyue,

Noted and I agree. I will fix the dst mapping cleanup in patch 1 in
v2 and send a separate patch for the remaining error paths.

I will handle the exact sized destination case in a follow up patch.

Thanks,
Mohamad Raizudeen.
