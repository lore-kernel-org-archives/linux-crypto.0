Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381848;
	b=AkY3jcCtTVBBIGVb4gyLvl235qbbl3CQ/2bbdqcD0pWJNS+gxsXj7seFUf8QGZPa0KPB
	 gQo7DUMBcGfmA7S6UllW6bKfcRV2G5ZuLksijC2PySaZG8KGb8zuJ5GRfSnd4EQqyRKTk
	 Z6KwyhpMxeQalev8PtiTLVLMRDjQGHgBuSQlE99WZXdPGrP9ng5u291UcEIteXITn3BAw
	 BaXUhhbAJi8jhgLUPDiAdTJkfjDJcE4MGXMEfovqxG+YbkUxMDof/iEKrq/DCV51NKtBF
	 7HWQUi5IOzgFmiDPEqkFOfe6NRAsr+DGUfBhBXs1VHaeDEM/d4Cc0yn+oXiZQyesvvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=m+aYzWNUnbyPdcAkXjOAs13tiDBUkkMobq8D41Z17Ac=;
	b=SgNv8YweUoEy/VW+ohvQzGKh9w0rp9SZIvdaIyfMswhfYFMRNq+NuVzFCbKgh6rRtTst
	 wwNyQtW4Vu3XAhLfxuIMDyxJM6tmmefozg6h7vuKLWCxvgt1f3jbK1ct3agDjYDpBxwBp
	 8PHzr5TGSA2UI10EMuqxud5Kxly/Gz+ob/pjPGUQp+tWrzeXca+CMisW7jGn+9q5UPz82
	 +IA79S5XQy2izUz8c862orA1ejBzLhTMXqtZI2EpCVwes4LRY5sfQ5jAxCsCG9jHeAqSm
	 1d6h7utdDh5d3272jm2qqG0lt4GO6ffLtK2LwnAtMOB5JsTTCeYpN0RYZLyhL9ka8DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pcV70ujU;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0473606A31D
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 00:44:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0473606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pcV70ujU
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f4b1592265so7692985ad.3
        for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 16:44:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797381847; x=1797986647; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m+aYzWNUnbyPdcAkXjOAs13tiDBUkkMobq8D41Z17Ac=;
        b=pcV70ujUqmonkAbQ7BvHLBzI5ysB4p2PT3thWlPueQUXuAOOesbhsAcRhgNJpk2FbV
         upbInoBM8TcMYuCyyLbTmJ3PsyoBCtGll/lX/1HtoF4FTLG/QsZLkvA/kzgFpLKE7axL
         MNr175ntvswWXtkYXGXhbCgsl2M1VszeJRlu/myArxwo34FLGQw0MiWegx19Th5gl+Bh
         Azou4tu2pHweT/1o4VgFdtOBUDGEICTwA8ZnT6sBuUSzl01n9nOKFv0r+wwKuFiFTTZr
         1mYVkK4vdxA38Hdfdk59Ji1KnMovWh91t9tWbtuSrvF9HB5VYLt54R28AfFsWwtdsvyz
         y5IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797381847; x=1797986647;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m+aYzWNUnbyPdcAkXjOAs13tiDBUkkMobq8D41Z17Ac=;
        b=DtAvdDzQAQNidMjZl/ExBn3i7p5EC7awsvIAiANTHqPZUlSm+ZTic34NNoNj57N6be
         9wFeUaZabPoKox9TeOFx4igSBgMWhhxbSKQXLRHqJTpDucMDtx3FKTlbb+1H9VZ3kD7h
         Iye8xP4qYlR/L+VJx9VBPRV4BckPNpxTzCIFWt6XlbqBlt4KcRY0Qv5ESTZEs4SdMfSr
         OGpGeRR8S/DYxGqvx/RhPzZMd7Nu0NSD3Uuv0K7a52Z59cvwttSQKqdDqhOAS/fDIrWL
         vAgs0IciquaJlzn4+JxFX9VHej4RDzQtYIrHjMohubWWWKzJ7huYj3qHH6LlinuxdYh9
         IqgA==
X-Forwarded-Encrypted: i=1; AL+hErH56eZZfPHEwg2Tl1s33oVxmqBeDxEjV+B2QFmsnRvKAC6bk4T2pmH0uIbkxXwUlV64I79kJAMo9L40FU0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSQ+Vsn5H7beAVEng44FJdefrC0QiEqqoDQv9Rb2Nl76xjMesB
	igPrcXaWMeZMExpRMvZKaBbJGrgZMB59crsPIFlknwS8YP69YvV9j0we
X-Gm-Gg: AZFdTZcr5Qp428m42+lnUgDpCLm/D/dJFPV0b4N4im7gwk4A6G2ShwNKu7rF4kqgP4L
	9rq+JVedEdssP6sPW2Zf2ioCQPrkbYY63zPkOdqHYziD05NKxISAxzZxXBpTaibVdQ8CEOP5IEf
	/WWh6uH8jzvpFNpjf+QCzFE4TI3gbSocA+vlwaBCM4M9TSFBDkJDq69Ab0349DDQGROeX362CfB
	42dg5VZoy+FT+zr53wRljBfS/m24nZqFopxyGydiKn7mLY43IM38/Vb7Fo0IxbnCHM3u+9y+dfp
	2X+6rU4kIe5AYwyrsgAR+rd9kdNCpAJYjgpLw2cKcjghyVHUaoYW2H5naQEwV2s7TAtc3mAZql3
	hg/e8IyVjlc7GZcDwpJ8a9uuNn78T8BN8FFkx/A0mByHe9uafFfWiS78T/Qk3gMr7Ge8RbElRhS
	T/TGvUgdit6moy6gjdOizRVTBihNl7ZAHFO2545WhVsu5VycSsv+11/iASx0UMy+bJOrw3VEOG6
	BcPEh4n+C6tVhiavsSTn2WCwacn7XsmlI2XE5429AMkLrF7pH8SV6qHD8jnLrBPJ6LlyJwVMUd3
	KsdVUYG8FbcRc7wwiinUJasPyKlgIuGHAwPCkId4++QXtKrQ/h/8bdcJC5WHP1T0xZSibhhxKfb
	oy5/A/EXVoI1f3E/i/Ola
X-Received: by 2002:a17:90a:ec90:b0:3b4:c0a:9b01 with SMTP id 98e67ed59e1d1-3b946024887mr767608a91.35.1797381847260;
        Tue, 15 Dec 2026 16:44:07 -0800 (PST)
Received: from NV-J4GCB44.nvidia.com ([203.18.50.8])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm3264473b3a.34.2026.12.15.16.44.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:44:06 -0800 (PST)
From: Jianyue Wu <wujianyue000@gmail.com>
To: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>,
	terrelln@fb.com,
	dsterba@suse.de
Cc: herbert@gondor.apana.org.au,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org
Subject: Re: [PATCH 2/2] crypto: zstd - Fail on incomplete compressed input
Date: Wed, 16 Dec 2026 08:43:54 +0800
Message-ID: <20261216004354.11921-1-wujianyue000@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215064546.17004-2-raizudeen.kerneldev@gmail.com>
References: <20261215064546.17004-1-raizudeen.kerneldev@gmail.com> <20261215064546.17004-2-raizudeen.kerneldev@gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Mohamad,

A few notes on this patch and the surrounding streaming loop in
zstd_decompress():

1. Unbalanced acomp_walk mappings on error exits in zstd_decompress():
   Both error exits in the streaming loop skip releasing active walk
   mappings (unlike the !ctx->dctx check right above them):

   - On `if (!dcur)`, `acomp_walk_next_src()` has already mapped src,
     so exiting directly to `out` leaks `acomp_walk_done_src(&walk, 0)`.
   - On `if (ZSTD_isError(pending_bytes))`, both dst and src are mapped
     and must be released in reverse map order (`acomp_walk_done_dst`
     then `acomp_walk_done_src`) before `goto out`.

   This violates kmap_local LIFO nesting on CONFIG_HIGHMEM.

2. Spurious -ENOSPC on trailing frame bytes when dst is exact-sized:
   If the last byte(s) of a valid frame (e.g. a trailing byte or frame
   checksum) sit in a subsequent src scatterlist segment after dst is
   already full (`dcur == 0`), checking `if (!dcur)` before calling
   zstd_decompress_stream() returns -ENOSPC prematurely. Passing an
   empty outbuf (dst = NULL, size = 0) when `dcur == 0` and returning
   -ENOSPC only when zstd_decompress_stream() makes no input progress
   avoids this, similar to commit 6d89f743e57c ("crypto: deflate - fix
   spurious -ENOSPC").

Jianyue
