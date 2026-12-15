Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324152;
	b=2YAr2vNpbt+MuelfYaPJoT9gPY/KpLcoexdL4KP+3Ah5fjNUZg4ZfuYMNm7mjQXlTKTp
	 nIwdh0PvFpALWOYQZNBgmqnKBRpDw4J3OosZ5uuc7ErP9viqqDJiTUfGltrf4ud59whTu
	 vdq2igGwIA5wOLO1t4LEqh13QXGLD5satqz0D9iUPHHmXFCjTzJL1wSQeAgWEmXRQh/L8
	 8Wg32KBCSqJy5UnKcsV9yIRKKS06j6A2uLHYy9xxRWy2uZNC58ARbISkUpCoZtxF0c56/
	 FTDvRCjzW5y8Ff7WRvYDC23eoxALGcGCuUWVNRLxwHhzgstD8TCL5ZLZsF9FWKH42fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zJuVm6PrmMWAhvDYAMvmmviTGO8Ts5SHfNZHQez861E=;
	b=K3Y8/3yTM+4ga7K+PzgppiXBUi9vjmDSr8izPPLoY/v3mt19DAu4A8Ka6tQrYNcNBFgh
	 ijqkYdAhE5ytQA+abxDA5WjuPHmxFTp1sslpBA6uhu9NqJBHGVlGOdJmhi3KaJbmfKVZZ
	 MuFXSvQFazqT7Xuur7IxAepOqA8niqXRr+R5aJRdC8VSSBEENh4ZVXP7AZRInW5ffKgMv
	 LsUDhclynT+QGM5izJghWo4AJXW/Go0QZeFjkqSRn+Hh/57nwUfhHF9sVgycr7fOpNehW
	 XCoCQxIZbkDSUhDp/lRzexxrrEPya+gPG3WGK4fYPG8DmlS2WpGn9ifs7yOgZ4LcDbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TOpOrZfa;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 469D0606A69A
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 08:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 469D0606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TOpOrZfa
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a18d15c4cso686210eec.1
        for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 00:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324151; x=1797928951; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zJuVm6PrmMWAhvDYAMvmmviTGO8Ts5SHfNZHQez861E=;
        b=TOpOrZfakfRaX7MZqJGCQhHwEbBXVQ6UEIByRUmOP8NH0o7dX391lK81EPzfsCxeF0
         Ppk5lNZ+HCi29CN0jqLozfoSCtdUh9mOGOk9aT5Nx+anmmCptIPW/MtFnD+HlCTEH6wf
         VMy2hz1mQOU/YtKjkIF72p0B+HOX+kcx3KpddQHI388qVUJKPtv6mgeBp2ELOCn8++Ca
         VFvue72dPf0h5FYzSrRDZptydyE50hJzez74/7ICwEE3+BUI1vaun9NtZ9bv4VR8nRTn
         SYDqNqO9t3GOYn/kA2sck5BuakhE/ikxA8oq+lc5zP3Td1u+1VxRLZ4Bsczkg3kiz0M0
         OXtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324151; x=1797928951;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zJuVm6PrmMWAhvDYAMvmmviTGO8Ts5SHfNZHQez861E=;
        b=cTDexaB2tC4Ia/mD+VWAiAskAexKwZH31O6hqfhNR1FTaRX+51nhbg05xKhuyAxY6d
         GSBlIgCwAxhjw4gMnN0+IsQVaX8ZE05rr3Hniob/yY0DZh4wXKtsvnOOvh+b/GTZCLXM
         /9Ddthfnd8k9z8C2nXOQxFVRA/x6O3OtMn263YE32/1miRuNZeIyiKFnVTNFEXpgayR7
         4C7y+iBvIs/F9SG5ySdZRl5hlmsUgabXZ8c14PW1TcUEzECUpJJGIrSQ846YtAne/Y1e
         hI/AxRh9D+TbJ/g47ope17CmCG++77k7UqTcH46lRjUkPYVRZ120lVu0h8CkjkYMhxWY
         LKTg==
X-Forwarded-Encrypted: i=1; AL+hErFKLneHEavogJ8Y5DnqnaHepxAVF20UKBKUiLZPD6xNOYlzlMVoVdSViq4co4/rGc66a5CJ5jeKkQp6Fvk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFDLXAbIBb1z400DwcLskMaLOQelwo/VEVEJ3rX5vWa/4U2F54
	Sbdg8HKGOrW77W51FiejpUU5Y61rsxnT8zl4WSdK1KxbhJu0REKcqIlQ
X-Gm-Gg: AZFdTZf+mnTP6SVNxWZgreLbNFC1wGmj8PDunVoDZnpY7r6RK7sYl9CymlKU2utmtWk
	tFbcZ0P/bVz031Ht6LIu1Uk7KltEUEszrmL9WYr4luGpsjafvnnmsgtM3zdj7sUily/fznlS/zC
	PKYTnKxJKY8Y/Hfz6i+YLrXN8VjURPJnTNWC8905g/SLB48rN+pQnsOfvNS61z3xsCwI5DcrXjt
	XorTaxfKg8Pahp9611jUxxVJ6xTPh4ZwJ/Egt4UwbE5GTskEx8B7FBPpzpXg7ym2heUl06rW7ao
	eLWsUcl5rP+70beFWlBvQBeYujmsgZbCtrLje9fHaEZlY46x9cJC8o7KvUdBWWYC34M4CjAuoVO
	1sT1OR/FuGunIKFLzE4qWGZcB+e/1lcyRdG+1prgeski3PyJobDjoIOy4+XsrMrMIiAKiZl7k1N
	4svhLQuWyRG3YPqrSKLlN2CC0N51hiwJRHDd6uPqAJVFTWaN63x101jJSQuNJQXwQqD4xHLZQR5
	Dd0cCLuq+B/j5qCoi0iWnIXXRs2+6ifhWTdrcI0L9mxf4WSIX11i1c2dkNTck/v4F8wWgfmAbIT
	Oe38owI/upvqiNBjxaLF40lS8SjAXRokEIHnP7UHHg==
X-Received: by 2002:a05:7300:6417:b0:389:a95f:28ed with SMTP id 5a478bee46e88-38a40adea7amr2003671eec.11.1797324151238;
        Tue, 15 Dec 2026 00:42:31 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm2702177c88.5.2026.12.15.00.42.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:42:30 -0800 (PST)
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
To: hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	chengming.zhou@linux.dev,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	kanchanapsridhar2026@gmail.com,
	linux-kernel@vger.kernel.org
Cc: rientjes@google.com,
	willy@infradead.org,
	senozhatsky@chromium.org
Subject: [PATCH v7 06/10] crypto: acomp - Define a unit_size in struct acomp_req to enable batching mm: zswap: Set the unit size for zswap to PAGE_SIZE
Date: Tue, 15 Dec 2026 00:42:12 -0800
Message-Id: <20261215084216.426-7-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

We add a new @unit_size data member to struct acomp_req along with a
helper function acomp_request_set_unit_size() for kernel modules to set
the unit size to use while breaking down the request's src/dst
scatterlists.

An acomp_alg can implement compress batching by using the
@req->unit_size to break down the SG lists passed in via @req->dst to
submit individual @req->slen/@req->unit_size compress jobs for batch
compression.

The folio's pages for the compress batch can be retrieved from the
@req->src scatterlist by using a struct sg_page_iter after determining
the number of pages as @req->slen/@req->unit_size.

Please note that acomp_request_set_callback() sets the @req->unit_size
to 0.

In zswap_acomp_req_init(), after the call to
zswap_set_acomp_req_callback(), we set the unit size for zswap to
PAGE_SIZE.

      acomp_request_set_unit_size(areq->req, PAGE_SIZE);

Suggested-by: Herbert Xu <herbert@gondor.apana.org.au>
Co-developed-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 include/crypto/acompress.h | 49 ++++++++++++++++++++++++++++++++++++++
 mm/zswap.c                 |  6 +++++
 2 files changed, 55 insertions(+)

diff --git a/include/crypto/acompress.h b/include/crypto/acompress.h
index 5d5358dfab73..6462fc46f4ec 100644
--- a/include/crypto/acompress.h
+++ b/include/crypto/acompress.h
@@ -79,6 +79,7 @@ struct acomp_req_chain {
  * @dvirt:	Destination virtual address
  * @slen:	Size of the input buffer
  * @dlen:	Size of the output buffer and number of bytes produced
+ * @unit_size:	Unit size for the request for use in batching
  * @chain:	Private API code data, do not use
  * @__ctx:	Start of private context data
  */
@@ -94,6 +95,7 @@ struct acomp_req {
 	};
 	unsigned int slen;
 	unsigned int dlen;
+	unsigned int unit_size;
 
 	struct acomp_req_chain chain;
 
@@ -329,9 +331,56 @@ static inline void acomp_request_set_callback(struct acomp_req *req,
 {
 	flgs &= ~CRYPTO_ACOMP_REQ_PRIVATE;
 	flgs |= req->base.flags & CRYPTO_ACOMP_REQ_PRIVATE;
+	req->unit_size = 0;
 	crypto_request_set_callback(&req->base, flgs, cmpl, data);
 }
 
+/**
+ * acomp_request_set_unit_size() -- Sets the unit size for the request.
+ *
+ * This is a helper function that enables batching for zswap, IPComp, etc.
+ * It allows multiple independent compression (or decompression) operations to
+ * be submitted in a single request's SG lists, where each SG list ("segment")
+ * is processed independently. The unit size helps derive segments from a
+ * single request. crypto_acomp does not expect the segments to be related in
+ * any way.
+ *
+ * Example usage model:
+ *
+ * A module such as zswap that's configured to use a batching compressor, can
+ * accomplish batch compression of "nr_pages" with crypto_acomp by creating an
+ * output SG table for the batch, initialized to contain "nr_pages" SG
+ * lists. Each scatterlist is mapped to the nth destination buffer for the
+ * batch. Depending on whether the @req is used for batch compress/decompress,
+ * zswap must set the @req's source/destination length to be
+ * "nr_pages * @req->unit_size" respectively.
+ *
+ * An acomp_alg can implement batch compression by using the @req->unit_size
+ * to break down the SG lists passed in via @req->dst to submit individual
+ * "@req->slen/@req->unit_size" compress jobs to be processed as a batch.
+ *
+ * Similarly, zswap can implement batch decompression by passing an
+ * SG table with "nr_pages" SG lists via @req->src to process
+ * "@req->dlen/@req->unit_size" decompress jobs as a batch.
+ *
+ * This API must be called after acomp_request_set_callback(),
+ * which sets @req->unit_size to 0. This makes it easy for users of
+ * crypto_acomp to rely on a default of not opting in to batching.
+ * Users such as zswap opt in to batching by defining @req->unit_size
+ * to a non-zero value for use by acomp_algs supporting batching.
+ *
+ * @du would be PAGE_SIZE for zswap, it could be the MTU for IPsec.
+ *
+ * @req:	asynchronous compress/decompress request
+ * @du:		data unit size of the input/output buffer scatterlist.
+ */
+static inline void acomp_request_set_unit_size(struct acomp_req *req,
+					       unsigned int du)
+{
+	req->unit_size = du;
+}
+
+
 /**
  * acomp_request_set_params() -- Sets request parameters
  *
diff --git a/mm/zswap.c b/mm/zswap.c
index e74e7d72c8b6..26f08f143b6a 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -857,6 +857,12 @@ static int zswap_acomp_req_init(struct zswap_acomp_req *areq,
 	crypto_init_wait(&areq->wait);
 	zswap_set_acomp_req_callback(areq->req, &areq->wait);
 
+	/*
+	 * This should be called after acomp_request_set_callback(),
+	 * which initializes req->unit_size to 0.
+	 */
+	acomp_request_set_unit_size(areq->req, PAGE_SIZE);
+
 	mutex_init(&areq->mutex);
 	return 0;
 }
-- 
2.39.5

