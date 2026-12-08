Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711847;
	b=FO0tcVVudR/hjpyERguQFGjfCSw3VL/oL14bdpS338h+LDV0AzUp9M1CnfA7bydW+57U
	 Zcc56Qze5Y9abu9vRNoP9aRSrfJNFg1hit/5i7/BpACmNmxjsEwXaR81c6d+tgs+Yubop
	 OB4/isCrHBHl9F6aWQBRW6W/ZMDOk1Z7PLUMELpjycwFPHiFPgTnxtcyDhUWDQQJkb2dE
	 /LYiJOSPTvcrbC3iAiF3xmyEB9doilWjhYDmV8MqLZiw57Ykyw7Gh6cS/pqz8hPV1HNzT
	 PeYX6bF16iaRdRILdiVwQ52LMisLB7eUb4/e+X3/76ddSe2xJ4n3B0F1xYlqwQF3WIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JS7D5yyA8GbRcRm0h3kxxLBlY1AZJV4WZuiKVe6/ZXA=;
	b=LlWiio22MuJuhho7enbsrQWrKahrfS9ynVikp2WDyv1zVieERccOzr73iQdq1PHwBoLb
	 Fk68uoUL/Rqfd0JG2NTOLI0zVJoD51p1hpVM61MnLHzjlfJtTsl6pdZcE/SkRN6RcD9yC
	 qOFdvVzCL5wV8aG97xi6bK2zjOhq2aI91KA9y8B2zg2FssdX19SMOEKVbLnwGpcMZlWcS
	 URTGNGjIqtcVJyavsCQ66mdT1lIkiwPcULo9PbLRVgGvo3zySfVHafi8TtOdUzDwmXOD3
	 rj4/oBNDELZUiZ0oMTQ4VTyBnQANp0jvFDtZ0kZyfqEA9iiAO8r7/SkCckx3fq0aL+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6hexbJg;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1625F606A335
	for <linux-crypto@vger.kernel.org>; Tue,  8 Dec 2026 06:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1625F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6hexbJg
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386c336eab8so693592eec.0
        for <linux-crypto@vger.kernel.org>; Mon, 07 Dec 2026 22:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711846; x=1797316646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JS7D5yyA8GbRcRm0h3kxxLBlY1AZJV4WZuiKVe6/ZXA=;
        b=B6hexbJg26/6z3J7WA+6XW/Ceu3RATSWnH1hJwZaEurIr+Q4FWil5nU2bgUjK8fzia
         lUYFpz1anVu/g4GIeapBLjMxPy9Z2McsiwKXtyXJjKM9D3xotOiloJGyC1wjgT9/mX0p
         lHqz6oIjyP6yo7Dt+GMzxQRnnCIxRYdFBnx0d7Frz0hTx05UXevtR6VVb3kYOt/QYTZI
         lSKxkZhxyWtQ1ColWaZl6w9N4vpLLBvl11ms/xviqxSczvV1afThiK9SOslcQQ23Ip4u
         NsHBs8iW6cka2iw7rgNJUrgkCmwkIFvNGKKWdCYK74osfCYyMJZ0pMWXtNSOJAc5pLqI
         UgsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711846; x=1797316646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JS7D5yyA8GbRcRm0h3kxxLBlY1AZJV4WZuiKVe6/ZXA=;
        b=BD8EohgKgZMriADc6flrLFiWrXejA+aQNvjUvix5m6awcT/28IpULgQSeIhNKO0NmA
         CshuNq9BUE60f6fQAn0U79eIasAFycMNCU1nI1W+7i/DuT7uom9VzhgYVusg3B8TWIHR
         SRTJdp6ZXLSuiMQzPHE8gs5Oo5k8q87qcLbRIznr6/XdJ5R6LHhjsmfdyIyhvjBIrE4w
         2neKTIfrtDyrTQlma/v3lmrIjQ5jxR3TBx22ir3AMBTQ4/STudE6QY4DRqm7qZ3GTByN
         uKwiVYy/MvrS7jWPHoPhUTQ+Khe04ofIg0nC4lZewpGcL8jo8wqRKHbmwkXIVFgPnlBn
         Y+Yw==
X-Forwarded-Encrypted: i=1; AL+hErHKOV7GmC66tzKAi97T1d7WH14dB54Gj4mkx2ER3G2Qw1gbG69mxJ/oscF+RUoAYOQ6LJ8kiilsBLqjfdM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsST/sdnqJOxv+Z48kxV2GZC3mPhZj9snWPUcJP6utLEB7lsUm
	T2PTqtPXahJqBBBzrKhw7rj4AvHrtuX4KDRa/dcxyaYVqExUfeOTZD0h
X-Gm-Gg: AZFdTZcpVQJ0n/tcqYaDLC3JK14PwQYyv6tY88lw4dzv7K89yu3/7bgjdYtNJqRYLkv
	TzJExOvOQiNciCeGXVyXIdecOwCZMQbO/Oal3VD2ePYrzcxm9kxye+EA4dUE4TwB2Zsgk7H6Em2
	CR/n1421+ZSvCARG4EyIGaMvzPb1BxgOONrDr8DD1XXoRFTWmTnMBvWw967yfIr6MVKLUSSDVff
	UOq2Jc9ye0KmU9CS7brB/8ldBh+pd8gTVmONOuduHdz6wBy37mZwUg4MrVY3H7ttu9JCZHLxCiR
	drIwt99Wez1xN05ScZn4g/CYFqZkU7K3fuO5kF4od3I/GCQ4qs+UHxmtaCyHcA98Jqoix9qbsH4
	IOpKNIj2Qhtz8LjKIdu12/fDbIEbuY6IJurYpgZmj/XgIW88Bw2QevqcgtVZ5/3XVIwYRxnB6XW
	Xnoazo3Vrq5Oy3uf2KvkWso1MY8uX42gDmZOoJR2zVNWp+WMUvvg9gpidE1u/xYvb5mbEQl5a5N
	N6zSsxdn4SBsg7lWRZtyZWeQtqdwofmeutLNE1/6V07LA8jr17YKEJDrYjUpmtnCb+o9RaGyvXt
	WK5IWtrfEIyMg7qHSggO8yQxqp2CBJuC+0PHDy6rsF5cz2Dd5F4kohn2GpH/oPU=
X-Received: by 2002:a05:693c:42d1:b0:382:75b5:e77 with SMTP id 5a478bee46e88-389ac08c5c9mr1678949eec.25.1796711845228;
        Mon, 07 Dec 2026 22:37:25 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389ad8c132fsm5068867eec.10.2026.12.07.22.37.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:37:24 -0800 (PST)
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
Subject: [PATCH v6 4/8] crypto: acomp - Add API to get a compression algorithm's batch-size
Date: Mon,  7 Dec 2026 22:37:10 -0800
Message-Id: <20261208063714.20814-5-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
References: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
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

This commit adds a @batch_size data member to struct acomp_alg.

An acomp_alg compression algorithm that supports batching of
compressions and decompressions must register segmentation support and
provide a @batch_size greater than 1, representing the maximum
batch-size that the compressor supports, so that kernel users of
crypto_acomp, such as zswap, can allocate resources for submitting
multiple compress/decompress jobs that can be batched, and invoke
batching of [de]compressions.

The new crypto_acomp_batch_size() API queries the crypto_acomp's
acomp_alg for the batch-size. If the acomp_alg has registered a
@batch_size greater than 1, this is returned. If not, a default of "1"
is returned.

zswap can invoke crypto_acomp_batch_size() to query the maximum number
of requests that can be batch [de]compressed. Based on this, zswap
can use the minimum of any zswap-specific upper limits for batch-size
and the compressor's max @batch_size, to allocate batching resources.

This enables zswap to compress/decompress multiple pages as a batch
to improve swapout/swapin performance and memory savings.

Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 crypto/acompress.c                  | 14 ++++++++++++++
 include/crypto/acompress.h          | 12 ++++++++++++
 include/crypto/internal/acompress.h |  3 +++
 3 files changed, 29 insertions(+)

diff --git a/crypto/acompress.c b/crypto/acompress.c
index 3a2bc42b4284..08b7f5361c5a 100644
--- a/crypto/acompress.c
+++ b/crypto/acompress.c
@@ -339,6 +339,20 @@ int crypto_acomp_decompress(struct acomp_req *req)
 }
 EXPORT_SYMBOL_GPL(crypto_acomp_decompress);
 
+unsigned int crypto_acomp_batch_size(struct crypto_acomp *tfm)
+{
+	if (crypto_acomp_req_seg(tfm) &&
+	    crypto_comp_alg_common(tfm)->base.cra_type == &crypto_acomp_type) {
+		struct acomp_alg *alg = crypto_acomp_alg(tfm);
+
+		if (alg->batch_size > 1)
+			return alg->batch_size;
+	}
+
+	return 1;
+}
+EXPORT_SYMBOL_GPL(crypto_acomp_batch_size);
+
 void comp_prepare_alg(struct comp_alg_common *alg)
 {
 	struct crypto_alg *base = &alg->base;
diff --git a/include/crypto/acompress.h b/include/crypto/acompress.h
index 93fa02ce818b..3ce4704dc879 100644
--- a/include/crypto/acompress.h
+++ b/include/crypto/acompress.h
@@ -593,6 +593,18 @@ int crypto_acomp_compress(struct acomp_req *req);
  */
 int crypto_acomp_decompress(struct acomp_req *req);
 
+/**
+ * crypto_acomp_batch_size() -- Get the algorithm's batch size
+ *
+ * Function returns the algorithm's batch size for batching operations
+ *
+ * @tfm:	ACOMPRESS tfm handle allocated with crypto_alloc_acomp()
+ *
+ * Return:	@tfm's acomp_alg's @batch_size, if it has defined a
+ *		@batch_size greater than 1; else return 1.
+ */
+unsigned int crypto_acomp_batch_size(struct crypto_acomp *tfm);
+
 static inline struct acomp_req *acomp_request_on_stack_init(
 	char *buf, struct crypto_acomp *tfm)
 {
diff --git a/include/crypto/internal/acompress.h b/include/crypto/internal/acompress.h
index 0c0d3fc8a9fc..2d4d302d1b3f 100644
--- a/include/crypto/internal/acompress.h
+++ b/include/crypto/internal/acompress.h
@@ -28,6 +28,8 @@
  *
  * @compress:	Function performs a compress operation
  * @decompress:	Function performs a de-compress operation
+ * @batch_size:	Maximum batch-size for batching compress/decompress
+ *		operations.
  * @init:	Initialize the cryptographic transformation object.
  *		This function is used to initialize the cryptographic
  *		transformation object. This function is called only once at
@@ -47,6 +49,7 @@
 struct acomp_alg {
 	int (*compress)(struct acomp_req *req);
 	int (*decompress)(struct acomp_req *req);
+	unsigned int batch_size;
 	int (*init)(struct crypto_acomp *tfm);
 	void (*exit)(struct crypto_acomp *tfm);
 
-- 
2.39.5

