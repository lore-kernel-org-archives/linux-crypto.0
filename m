Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326897;
	b=kTzR8auPth/LHf9a6wccCE6uPNTg0WVFu9mfgkv6nbmrTbCwJ3ZR+112xERAjbjVMe/O
	 MhZJTtprrWd57nYqcgXvodmloxrxihPObPc/1v/FfVhj3rjroF64zx38zmhu1DPvvCD3l
	 nYhpcONudv4J4WqaaBEqeje6RMvrgsRc2/jweapYxekjA8AsjQnKNnlZvbKo7wozlpxF0
	 E8mQA0OE95EOn2SLIgdRkNxapygFStoRhzYpkfDk95pKLN8Wks6tchz2El2iI+So4hKxj
	 WBWcxWwaamFYymE5JvrvbxdngfTjSn3Kpb6KmCGoGHL+aZyc0w0mfyJY0Qd0WcWcsbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hyLS6BFArZJ/w4DGlekBM12QBEx/3jn3O7rRVToDJuw=;
	b=V0v480iP+gvNFzYaFOp1RqZwFVo9a34wk1jqYkU0lxmunkU46Woa8nnBfUPBcFGDThsH
	 u1W6YOxs4mbrgMrdGgncXWsDLJzKkom2ImZIPrxeBveqpvbm1/AMgqINlBTQKFQMgUdhL
	 AF+2rbQTwn3SsCv0Zf2t9fvzBZ1VaNQP6AfmzstS4hNOgMPb+l0KLVjvqYDX8xw4w6gqo
	 i1rTlcovzNsz7V+IHDaOv5Z4qhGH7ledhR6py9so3MssYbKFzH8xBviKITfSKy/I95C1i
	 jsDTuh2ygAs2/uPrR+ON6j9usAtoR2AAtpukY5RA7wfYzpoOXgK7OjA8ADU5BlazI8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eox9o0b2;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2010606A31D
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 09:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2010606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eox9o0b2
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so216341a12.3
        for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 01:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797326896; x=1797931696; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hyLS6BFArZJ/w4DGlekBM12QBEx/3jn3O7rRVToDJuw=;
        b=Eox9o0b2nUi5ZIumaB/d+iO77z66OxTATAxzrQvFYXCZgzA3Ks9xngSsCrchyBeSoD
         G8ds0N9c3yauLxr526qBeiq7fLCF4cHyNsxgzwkPiMfnX8tc5JHiA+dMAvQMJp6JGauK
         Q4SlyIMMfSb3rrJ6chgfa1e4bFqPoCW8UqrOTWhhgqJotfBnGxjVeKsw5tU4/DrYCfIA
         e7letss0oiZoz5AkIJycyrWfnNPRY8uBF1jTHzLUM2MZZfa29U6AF6T3uqR/cdCpu/9K
         PhcWsBO+byZ8U8x8THmA/tbx9zWZJ5Oj8Wat3pD9bOKas0jL2ut8xiJYDiOwSV+yfXXS
         F3eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326896; x=1797931696;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hyLS6BFArZJ/w4DGlekBM12QBEx/3jn3O7rRVToDJuw=;
        b=eLRBFEF1dNNSvfV7/cmCv2hZqvlvBBlmzkqbNP/tGUNNyMU16tEuD+rXcnt4xNeusG
         4MZIfpylwVRpXhe0zY/dkNi34YiG5o38l6XNGCqUX7Ep6oWTNWAv3eX5LZX4VV6ZNlZI
         y6ZapnO1g+MVb5IzM92IcnXX0yR5nQhpQWIa8dT+Oq1KaLy3D2IMi50uNwZ3vPS0d+QH
         cOv5ACTeeIP1yIfFzhb7LY7fGR+QYsInGp5y97aou6bCmQXOT11dwnaKM3zHuTRWiq8L
         6kTWL91ryZZj8K/jkJzGbQYAfPHsCYsaUZLBTIO7Y74N1dpmXef0fNW2ADGrR4gja15D
         5jZw==
X-Forwarded-Encrypted: i=1; AL+hErGLA73B1eJ0s26EPH53ei+oNuQsotaeCiv2hdxSPO4Tjs2Q+BIey4zzxeD+mG6HhH7l4D/4OqsVk988FSw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHFoJhibx3BTt92AowzzPJv0Jovd2Rxi6ia+5MXIHldqyAg9WP
	1AsCshrzch5ggqgxFgvAVzIuzTa+EoadyxnTASnbQb+2BoPottVdIoBA
X-Gm-Gg: AZFdTZdCoVKMslz1w7+FaIHoyBtZrTBdEiHXXWcWvvrUV/8S6ULC+TqkUvohOFaZoaU
	8JqPWTt7QV5cvip1l6RulOW7eGT0KGD3Dp4z0aegyUtsmyfqwLX22O1g8JRhGTdoV13cRWcSHIj
	RBOghLZtIMK6R6WfygSKnB6Z8l5sVrnOmuHzuNzDp/v1mpDaQugkZehvB1LlYwkA3BSbBknzoLE
	lem2JgHgAu4dttToa+kLdxbauH7++eVKMWdfq22RMXfijR+3kyQ2590xQmDgvGX8pvt0Qt/d6jH
	qpqnFlraXHPvO1FnLzecxIyR8wsTRymiKmP7kZRCEbq6xoR94DSe+Lu7nvTyhzdxi7UXjo5Z1Ow
	P25Pbr7hOd6z+R7qJOppQd6b8332X2lb/Wm0nzSVV1Eq8FI5V83z1nFto/NnOjLVawOfJW54iCi
	yUVlDqRp+DQsZLy3pQZPzxobBM+1Dr19pVt+gV021Oah984FMLl8RA1P+VegSFv/A83j8cbGe3B
	eIMxeWQGZEaW569FmtenR6h9SN+B+UMv3oH3A/tNNWRVLRpG9hmc/OSOrYVA8XS/Qgv6Hc3pqAZ
	bFolcSgLexqYyV2VlhO0Pje+2xUFmuyMl0IhiHB22YqHnh3195eBvIlAHesS4CsfntMm8S2l733
	KaQ==
X-Received: by 2002:a05:6a21:3282:b0:3de:7add:653f with SMTP id adf61e73a8af0-427064003b4mr1350192637.44.1797326896067;
        Tue, 15 Dec 2026 01:28:16 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.10])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c8485ba2sm1042604a12.28.2026.12.15.01.28.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 01:28:15 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Nhat Pham <nphamcs@gmail.com>,
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>,
	hannes@cmpxchg.org,
	chengming.zhou@linux.dev,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rientjes@google.com,
	willy@infradead.org,
	senozhatsky@chromium.org
Subject: Re: [PATCH v4 0/8] Batched zswap_store() framework with compression batching
Date: Tue, 15 Dec 2026 17:27:41 +0800
Message-ID: <179732683649.64448.17440753114125554794@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <awXr6iHBR54wBB05@google.com>
References: <20261120041906.5785-1-kanchanapsridhar2026@gmail.com> <CAKEwX=MLrDn55wmVKKba5=PcU+qFpkEbMmN2SjGTfTBiFKX8cw@mail.gmail.com> <awXr6iHBR54wBB05@google.com>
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
Content-Transfer-Encoding: 8bit

Hi Yosry,

On Tue, Nov 24, 2026 at 08:29:33PM +0000, Yosry Ahmed wrote:
> [...] I confirmed this by a hacky patch to shard the class lock
> into 32 locks, which caused the same usemem improvements [...]

I saw a similar bottleneck in zsmalloc with a single zram device.
What stood out was how much the page contents mattered. Depending on
the workload, many workers could end up contending for the same
class->lock during reclaim or when faulting pages back in.

In one controlled test with zstd and 32 memcgs, most objects landed
in the 288-byte class. Splitting that class four ways roughly doubled
refault throughput. Splitting the 32-byte class instead had little
effect. With a mix of object sizes, the gains were much less
consistent.

Sandboxes running similar workloads on a shared zram device might
also put most of the pressure on one class lock. I haven't verified
that in production yet.

I've also been working on the swap queue series with guidance from
Kairui Song and Chris Li. In my tests with the series, spreading
swap writes across four zram devices reduced lock contention and
improved reclaim throughput. Within each pool, though, a single hot
class can still become a bottleneck.

For the single-device case, I'm exploring selective sharding. The
idea is to measure contention per size class, leave lightly contended
classes alone, and choose the number of shards for each hot class
based on how much contention we see. That could improve throughput
while keeping metadata overhead down and limiting the number of
partially filled zspages.

I'm still working on an RFC and would appreciate feedback on whether
this seems like a reasonable trade-off.

Thanks,
Lian
