Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265679;
	b=YnXw2Lb+PQxKF5qo9MAszYsdJrule/IhORbpD6I5UjAPeJbCxX+/eLdYnbU5kJYAHD1U
	 GSVgF75PZmQjSRPIDvydcHNeqg3FB14vNfiJiK0GmYbPaF3lEWzAMx5di0SA3nfpFFKNF
	 JkhVevdRpqwFPLMQPVqu0OLIrf/xpLPxq19/HTAe734mrPowq2opoqaJu3YPrI6Hl+U9+
	 /eT9wLbXka4VL5+8vx6LoKeISVLy4xj/56oyQ6/3CR1Y5/JLp35bhrbhASZ5u6nnA0Qea
	 bkbFKdCfRWOaOW5JEPbosdxSMF+bfMyUYVTm6arrX2Ijo046LKZihDEN2Koj0a0T6BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=uKnFhyi7GPMH4mmXGTANUAn79RXi1xOwPgvVMU5OEDY=;
	b=R/PxjiMNiTLXxUoKN74NsFyr9C7Ud9Xrq1pEk7z1GgJlx8L69wWvLeO95G19vZvqV7f3
	 Mzsw2EzcHRfkv7+5S5Fnd7A/Ysk3ueGut51o/DOSRnF0hdMXCLA6J+Z/NR8PrQIvvS3j6
	 hs3LuNMhzG+lKCJ4+2ja+3Om+dT2OLd/2otIdSiah1TtoQg19gOVMYcgQ0xQJYcalWkK2
	 GOhHYG+Ff+IK3ehgX7AvlMkSO+Ot93Xk393mOzJNXdBgVVvI3ZD8XaMhvELquNO+iGPxJ
	 hn8VOjZnsg3KR227tgvKq5eJW5hbwi6JpkhK97k7mjsrFMc8PI5AdY4Vt1C1L7r9Dow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=CheIBSiY;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E526C606A32F
	for <linux-crypto@vger.kernel.org>; Thu,  3 Dec 2026 02:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E526C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=CheIBSiY
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38431138772so18783512eec.1
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 18:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796265678; x=1796870478; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uKnFhyi7GPMH4mmXGTANUAn79RXi1xOwPgvVMU5OEDY=;
        b=CheIBSiYEzGHXgAklL1J2Lh1hd9EwOZ3lKXDO7xlBVfQu3r4e79EzTkPAfLc1Jywpx
         wPQKbsd1l3bY6l9OMxNdq+Pcqzya5155KYmeuhqxYkcE7/hx+QsgO+vu67vEJ6xH/2ET
         imjdxp/ZPktaXMwp6j2bd6CBYLKE3hTG4IWQ4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265678; x=1796870478;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uKnFhyi7GPMH4mmXGTANUAn79RXi1xOwPgvVMU5OEDY=;
        b=qP5/FJ7ozQrOGc3bYi+rZ8fdPTHhpiOkXamvyIKwIAh8FwygOQO9uRsKRSJv8s65gM
         /yYmF/yB22ZPUN9L1U9IgeDliAFznVBIxGcY8Gf/hZv49go2B9o2K8lt8HwuNvLgtrkj
         I9CcALhB1uemUkyY27YcTwX7LoJpmcVze/U74I8ItJ3Q4HsrJ8tgeM5w0xG2+v9WOQOI
         nqOilGsumBRN71536t7r76HyYFx0c1tWEGFhDh7aK1vYyOi4q361smlxLBW/ML2YKf1Z
         2RDLUnvEByWgSbYKZF9NGTzVdIbXj+/mOU+hnRngCWHN/AKJfZyNzPiEpcX2yApPsZ/U
         hKVQ==
X-Forwarded-Encrypted: i=1; AL+hErG1P2alBBecFrUe0HSc+oF3dbiqkU5YfWfx2/qS44QglpR4wcEZPLUWgz6QGA7+P6VvwLu1SGH7unEax80=@vger.kernel.org
X-Gm-Message-State: APuU4Z8dld5opg19xsFZ0LxIp5KLlfKvEOrZIfbM6wseT6KVtd2fvhUu
	KRTsFabsvMQwzXA4AIutyRBnoYFQV4pubCL2p9EipLbEXlkd/8Z32juhgD473kceJA==
X-Gm-Gg: AZFdTZe76IrgvhOpkhIBCT7mtLC1nKWzccJqkySM9VWTzmA8b7Dri9z50A6TYKVbJ99
	1quC/HiA7/0E3bacvusmsf30Ho/1eh4mtZCTS65Wy7l9chWk79jBW5duC5dUVc9CUznvoEbkXtQ
	4Zrmd8aP9UmbuULP1KkTVnUZGub7vAZT+xwwy3MICEkwujNEV7EqVQv5iNbvAmw30Z2nFKjOLzc
	3fumMSd2p2YN/4R05BZ5XM8EGUsPRNcOKT1z8zBLHV1hEYskntihSmPKx49m5U912RaaHWAeZLu
	8i112xP6gt8V4twO6P07HBQgZr04NSfTOHlYN67xJvq9rhbdi6ZJR56G5ZihnzzWgal65k1J2UA
	s2ySOfWoojZxXuteCkETnjUEL5rSEVZ2Znd0raBs7sT4ehf5epqBeA96XokgHLGzgXCN7HDNc8V
	U1zkIS4yqGpFx3YXuSdwcZtPYAO4RRn23wwp5IvAulRmnk0+zT5cz31BCKs/uexogqpRp15E+ux
	kgc07y7l6Dwjm1dghhGidQ5/uIpd3PcdFqhz2GfDeb9g4n1Xt3ryeddxhUaB+MrjHkz039BlJl+
	JNf1EvLwx3EYirLt7Lqov0HP0Wt5Lsi1XPOQ0CQLeU6WKwMYcOEjx+UisFFtpnG0Q45ud1mUorf
	DfbZKWY2j/Hto2w==
X-Received: by 2002:a05:693c:65c5:b0:386:b5ce:4627 with SMTP id 5a478bee46e88-386b5ce496bmr29584568eec.30.1796265677994;
        Wed, 02 Dec 2026 18:41:17 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386b9bdafb5sm89953363eec.9.2026.12.02.18.41.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:41:17 -0800 (PST)
Date: Thu, 3 Dec 2026 11:41:08 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Richard Henderson <richard.henderson@linaro.org>, 
	Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
	Minchan Kim <minchan@kernel.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Jens Axboe <axboe@kernel.dk>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, linux-alpha@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mips@vger.kernel.org, linux-parisc@vger.kernel.org, 
	linux-s390@vger.kernel.org, linux-block@vger.kernel.org, 
	Yann Collet <yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>, Gao Xiang <xiang@kernel.org>, 
	Chao Yu <chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Eric Biggers <ebiggers@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	David Laight <david.laight.linux@gmail.com>, Sungguk <sungguk.na@samsung.com>, 
	Jaehoon Chung <jh80.chung@samsung.com>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	linux-erofs@lists.ozlabs.org, linux-f2fs-devel@lists.sourceforge.net, 
	linux-crypto@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
Subject: Re: [PATCH v3 04/18] zram: lz4/lz4hc: size the streams by the
 library's constants
Message-ID: <axDWqh9eKrEwPl26@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173352eucas1p2d976742de8a458d459de6650e3771c89@eucas1p2.samsung.com>
 <20261202-lz4-vendor-upstream-v3-4-a53bffa82fbb@samsung.com>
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
In-Reply-To: <20261202-lz4-vendor-upstream-v3-4-a53bffa82fbb@samsung.com>

On (26/12/02 18:32), Michal Wilczynski wrote:
> <linux/lz4.h> gives the size of a compression stream as
> LZ4_MEM_COMPRESS and LZ4HC_MEM_COMPRESS, and lz4_create() and
> lz4hc_create() allocate by them. The dictionary streams and the per-page
> memcpy() use sizeof() instead, and BUILD_BUG_ON()s tie the two together.
> 
> Use the constants throughout. The vendored library that replaces the
> fork later in this series declares LZ4_stream_t and LZ4_streamHC_t as
> incomplete types, as upstream does, so sizeof() stops compiling; the
> library asserts the constants against upstream's layout at build time
> instead.
> 
> lz4hc allocates its streams by lz4hc_mem_compress(params->level): with
> the vendored library, levels 10 and up need a workspace after the state.
> The per-page memcpy() keeps copying LZ4HC_MEM_COMPRESS bytes, the state
> alone, since the workspace holds nothing between calls.
> 
> Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>

Reviewed-by: Sergey Senozhatsky <senozhatsky@chromium.org>
