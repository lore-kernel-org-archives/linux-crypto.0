Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797389560;
	b=lBpe5COnMbciuE57NM8eW12DJ4Cnn9oqyXJgHBZaIRg6nYkIhg5I4LcCVBZ59Q4lYkiN
	 DzkvEk7a5tLB0vtOiP7NZ1VKs2dDq/II04Eakta0uOu98zN/q4qpkPDlmTllLJSVx3qr8
	 vkltrFNXbMPz9V8XlA6X9DavIDG51+qacOBOCeUVJ1FdIpd61jTdamS8+dZirFUi4wd06
	 /a/bLh8qAXeqndQlSfd9AkEmd/hakOhRjJpng7WhnnUKwT/5ZaLgreGfOv0odeLX2tkMk
	 HH+kzR093Mi83nErRMRUMAm8atx8Acpjd0313Q31p8laa0IvSCO0w+0Ncz1CMjhsKbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RbXLRl54FGT2KDcsggAUXGpW0dJw8Y5/JwYtBdGZK5Y=;
	b=NVxDiW5vy8Ys6iWSOO/yph60i3eTh5/sDjHxPujryXrO05sajlyQw+rZ+goh/AECpE6q
	 c93el3L8+jiCGkp4r6bv8YLGT6dOjfkI5Km2GD116WwEfHTAS16dspUSjPBSKRk96yaR3
	 Zs7ZGzXoEQyOQBdzYtpKiuEfATGaOiZyOhTpqAs73U2j8AGYXfTdt2md0Ii3cN7ysiP7Z
	 qpOk4z2+9NEsy5/4KsmrEqvwTx3edm+lEumxg91LCgfiRX7jbfzMkd15i4yKP3zPtr6Mb
	 1N443k/ctu9LFrHiWajqJLyM5zORsgNN+CvWUD5iHXQHy7Wcnejx7FCXQ1onEbE7GHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dQFPiq9U;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA2B606A31F
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 02:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDA2B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dQFPiq9U
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f045b921caso9040755ad.3
        for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 18:52:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797389559; x=1797994359; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RbXLRl54FGT2KDcsggAUXGpW0dJw8Y5/JwYtBdGZK5Y=;
        b=dQFPiq9UINGsMyiYWOPuKb6O+f8w2gmMU3yCTGvaoyqtTo6MF0yDDMp/mByChvLtvP
         YDDtbacGuEE1e3o4xb4s5MrVfhpljzgSzlUetifAF9Wkllq33rl5C62PFglX/uCoHG8z
         8f2ty+kM1HiGy2vP6cTHNatR/emSqA/+wta6080iQEqMjeU2/dBcZHrpgcT3T5qB7BzM
         ZtMnuocaPR8w/WNIffTQ96FNhQKeO14v1KD0iGxMDecS7z97RylH/ugAqOuxjVi+PTTN
         BdsrIFfLu2YQziAUrlLip5pLiUCzs/z1DxkzN2i4m5b4w1XQYXuAr8XfO9mrEsGaFSGo
         aW4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797389559; x=1797994359;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RbXLRl54FGT2KDcsggAUXGpW0dJw8Y5/JwYtBdGZK5Y=;
        b=XVTibBHCSZkXE6IgPl8+sykIxDcxFU40LqBO7GNox+mxmTEoBqVg5zdud6qi9LF0Vt
         WKYmct17pr2Y39+EQTXfRKzWVKFDecardEIUpfwp230G0h0YiSZ9IZA1OJf7OVHtjtbl
         VxOcJvx/hZ/CyTxbpIjEQKmO5naQoYlcTprgZitDQrIH+sfOWSjZXI7Z2nm7qmZlsRyp
         XrTQvj+fjBxuwc4rxluKr2cbDKMtaX+qvOAaXwa1o9ZPce+5zQXYVA5pHX6yEHAfSdXg
         5egEze0Y4cG3QO6i+lK0vf+krMKpNVe82B0g3967IxiP1Sna3euq5RGjR12oHXfKqDbX
         2REg==
X-Forwarded-Encrypted: i=1; AL+hErEh4uiXDc6AuCFhlzz7Yw3i6Ba9tliCDL6QfOoU78pj+r5OYrv6uRCeQxzQsLdIATA69DwZxqfpwCuPthw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHGt0rFJwmiYfrmLQIiF+NNNBPIs98XVIeq8pNW5XnBwQwfK8Z
	Nm9k9nMD6v35aBdDxvYWVmro08K9+4+JqeFAbx/0v8KFcLW1N37QgkuebhHTQYwx
X-Gm-Gg: AZFdTZdsl7QKzUecJ9S3oDaApLkdhTlKmqBhnDAwpagMTudiuJp42nlj1TyxEI98TFP
	+dueSrZ2WVvvJN/lRV5H0kS5h7gCne4wm7dtDeHTOjfPbuyUI230nczLHhX825F7+fDdX3ZocZB
	WP0LiCBRZfYOGoNHGVYpvF350WmnjfgYyzqse0f/ZDquUJsxDBPLOk7LE5DaEDnoSLuROxhrdWA
	8bBWJlMkPsE3QK7DgKyy23V/Mg1y8MdJaG8W7SRHdXLfSyKj9j54H0yOKkEF1gqwoqJW7OO5tg2
	04sXON4VPbkVkN5/X2e428JQdcAab5UU8nrGkHLbFPF12SMHTohnRvz8vVBCPKOCC1sDqUtbRGg
	/WdBezJ5Zcz9MrVw6p0d9fAeogEQ62iaHZ/jCmOYcb7cr3svSZWtz9mOdIYB0Q8UhAdJpgITIwa
	4iFlNNR4Eed8Va+isaLUBKWoQ3g2q296hVcVi+HDVA8toYMrw8dB1Vz7GEVUjSywTjRVTMekzl2
	dfVKmY0f950p6pim/lagi9bM5mtIHLx9oq/WSKOpHxRPSWrX2c+Ghf8bS6s/9j6n03yassvZwIX
	UiQNeCP2KGPRhjA9V42zUPybfCo4BK8e2YFcd+4S1fMSyBLt1fBOoLVkhpzI6A1gr9HXeJPrdyn
	KU25PzGXnVv2o/UCCi1tjnRuF9Bk=
X-Received: by 2002:a17:903:2ce:b0:2e9:3ec9:5ad7 with SMTP id d9443c01a7336-2f5212cc52dmr8911285ad.39.1797389558700;
        Tue, 15 Dec 2026 18:52:38 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56d02sm31357045ad.32.2026.12.15.18.52.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 18:52:38 -0800 (PST)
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
Date: Wed, 16 Dec 2026 10:51:33 +0800
Message-ID: <20261216025221.14837-1-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAO9r8zPz8oWBusGcEoKLNRDjYYxUV3RetrxgFXWtaTp1__i94w@mail.gmail.com>
References: <20261120041906.5785-1-kanchanapsridhar2026@gmail.com> <CAKEwX=MLrDn55wmVKKba5=PcU+qFpkEbMmN2SjGTfTBiFKX8cw@mail.gmail.com> <awXr6iHBR54wBB05@google.com> <179732683649.64448.17440753114125554794@gmail.com> <CAO9r8zPz8oWBusGcEoKLNRDjYYxUV3RetrxgFXWtaTp1__i94w@mail.gmail.com>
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

On Tue, Dec 15, 2026 at 11:24:29AM -0800, Yosry Ahmed wrote:
> It would be interesting to see how real data from production workloads
> is disturbed across classes.

I suspect sandboxes running similar workloads often have anonymous
pages with similar data layouts. With zstd, those pages can compress
to similar sizes and put a lot of pressure on one class->lock.

I'll work with our sandbox teams to test this on production workloads
and compare the distribution of objects with contention per class.

> Do you mean collect the data statically, or dynamically shard classes
> at runtime?

I initially thought picking one class to shard at pool creation would
be enough. That's what my prototype does today.

What changed my mind was a test where four classes each held about a
quarter of the objects. The 1568-byte class accounted for 42% of the
sampled lock acquisition time during reclaim. During refaults, the
816-byte class took the largest share at 50%.

So yes, I'd like to explore adjusting the number of shards at runtime
based on sustained contention on each class.

> [...] However, sharding classes like that will often come
> with fragmentation so we need to take that into consideration.

I did see extra fragmentation. For the 288-byte class I mentioned
earlier, four shards used 40 KiB more than the minimum needed to pack
the same objects into one unsharded class. That's just after the
initial fill.

In a separate test with the 32-byte class, I started with 131,072
objects and repeatedly faulted half of them back in and swapped them
out again. On the 12th pass, with 65,536 objects still in zram, I got
these counts of 4 KiB pages (median of three runs).

                             1 shard   4 shards   Difference
Before compaction                822        953     +524 KiB
After explicit compaction        512        514       +8 KiB

The gap varied with the access pattern. Across all 12 passes, the
median at half occupancy was 1,024 pages in both cases. I haven't
measured the latency cost of compaction yet.

> [...] I would honestly
> start by looking into the current locking schemes and if they can be
> changed or optimized to get similar results without sharding.

That makes sense. I'll look at the critical sections in zs_store()
and zs_free() first and see how much we can gain without sharding.

I'll share what I find as I go, including any early results from the
sandbox tests. I'd be happy to compare notes with you and Sergey
anytime.

Thanks,
Lian
