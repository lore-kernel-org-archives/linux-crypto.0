Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835386;
	b=z6P4g2LssQyybXl051QKeQbRfJ0T6nIY4Jgzq88Oxqrm3WCcty/WosHfpq17Z12OEPqU
	 NNgBFxNvo1eb1soYelCyhkwtf0RyfT14FziCppKf2GI5x9wH6VGxNnVdwrBmw/mUq3q9S
	 7j/bv0OzN5X8Ug7sem7OsuVP+f/fHEBlhHOwiB44F9PjQTHyUSkKMs1rSC3RIMvii7K+m
	 xDiM7I3Yj0W9qlanLNLGmyD/i2p4krHbIZO8TAEHcS2RVv53WnbuooV7fsjlcHYIu/XT6
	 FPSma4sDnAv97AO5wsUWSzHZW/zVuA5Cy1CxMqT0qTKs9gV4ED0kN54EymXHZ32jt9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YllvwzsPZ2WfY4KsETvWoTpXyFmrTkKbYfGlwhrdpnw=;
	b=NNqx3eHft+bWOQXwCC4fLejNdh/u8YHeu9rE6ENoFKjZwZfJKykIbcGNVBk+uOWc2t5s
	 YXc27JB4klb8BPAc5NNSVACDtQrYsyllB8aoXzGPWz0Pof/CpGNT0XL4d4wPbx4JzCz0z
	 6fv6o7hP6kgcSVlJ0IOHuGZIxXUuttasDb0thExghZ8pKG3i4A+lzjTob2v833YiROlwh
	 GxmrTQRkByNGAt4FHGlh/6DZ/vTNnFe1tjVlGKmZJGweHEdmPa2N50rN7EqwYKGfrt6g1
	 MCfVJuIdYro6GDMfoIqUt+3AC9JKcBCVTXE7g42hxnIKLxrH8wvsXAaHnHvQrljN9Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqQfqEUE;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F464606A339
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 06:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F464606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqQfqEUE
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a456f1491so12158707eec.1
        for <linux-crypto@vger.kernel.org>; Sun, 20 Dec 2026 22:43:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835385; x=1798440185; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YllvwzsPZ2WfY4KsETvWoTpXyFmrTkKbYfGlwhrdpnw=;
        b=ZqQfqEUEVMmINHQZD4mZklMwi0fkQra6TtD4p3sPvL2ln0LDtRjgqdQ4QxXSfRZ7ow
         aCkM7u+9SnAAgjsjgaKZEpRbUhePjwdKxbrBoaUkq/hDJedALxAyIZom6TIym1qhuuUA
         8AV+pMhmuL/HFsSUXv99PxzmNAk9RBnwOnL3Lbssp1Y6bnAv8Gsf2m9yWuvUeK2i7B/f
         vXmcpPRKpDvsucjYiJzK8FtSq/wucOLg0anzV3wMmXjvNBCx40HyyQ6n7vMloIQ7P7qj
         AGMpt+fAvG5ufAcHzJ9OReUy0Bvnzwk85wYqCop3siUCdqwbZQECCfjZw2n1kQvW41Fd
         uvLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835385; x=1798440185;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YllvwzsPZ2WfY4KsETvWoTpXyFmrTkKbYfGlwhrdpnw=;
        b=tHXRWtmlWa5O82CJTuxKThLzGkGZmKdo9hkXbpgFYGtSeeB5Wqj78bJytwg95GOsoI
         u1yk/+e0VveRcrSDQ9/DkLTYXKnd+6U4juyU3V85PzgSGR49gZl5jU+ZW4SK6bUcydQZ
         Jr2EbwUlDWq/oGucrRluaj9xEEIC3Pry5wwAqIOJmkBkjiwyIqoOmTsDSMHd78pXtdiE
         zRhT4EU0En6r/dSGdCkRkI3VEyNJE2g5OoBYZ0bYeP/GQJd+vTBjA5swfR2qd1QeRj+5
         z27NE74+WcxYfLrJSJT4kKSE3ycjEbMEhAZ1EDa5RvpCKuw3E0vAp/vl8zt56IWb9VEA
         X7WQ==
X-Forwarded-Encrypted: i=1; AL+hErEH94p1V4+Rftj4NIhBY4j71g48CB6Ze2U3UBBNfRef1uub1f7qG49ajp3ObUtjLxUB1chQ1GcLhyUDGhU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxeLtKM9w6as6LjmaV/KCDUwm6+LYYMmNkKuIsVFKzT6F2mQIY
	znH9xznJHVDp6Bd8gwpBaWlEQDbPaWqd3SIcrVzmIpW4AaPYbdUEUnk+
X-Gm-Gg: AZFdTZcsLH1+dLbuTDhX89b8lYvXuyc+YI007z4e7273iQ6a37rQrw50cn625s5UQPg
	U2wghzBLogR+j32bM18TR1xgz0gurhSe902+9th36CjHmoo8S4tT7X50MnjqoXjhiNup60yHIjc
	ls73X58UPA8t0qBbneD9QKW9loFiEpsmrYvVr2coQChhmW1grHcoew947WZwrSVcWkbnKw077bH
	OtLTC43n8F6WWVTeSXri6c0DGUcKpU3RFypErA743vHaF5dAx5RuVOTWF9sdMZ6JL17fGQXjkGp
	VxJ9bX1Lztc7tiBd3j5M74UMQ91rdzZGXXrgSdLTys0qZFKdc1/r9Z0NgjiL2nmeosOCTKUOVZz
	wkpvfUeSBQBvKsV53h/Ye+T2GJufyidb5Y0BG/rKQ3ZHnlhaNy3ZEF85TWwYcE8wlib1HAREHWg
	xB4WIlXWIpOu4AHXD/MPDKrNYt5w95CUe3zxNLsUyHKJivwYCGiwF0qYbu7Skc+UWX+WpfuBqHA
	P0N6191cxKd+TA1SG0udR3/RVcvPCrLBW8t64TRjS5qBCbGwKt8hFRHcqG8mPi8mbqH4Z3w45dg
	hsDwvzRn1s1znyvsGUVfN0Nzw1N4MbDBBkXwAT9c0bI4I3+QNnGm0DIA+WFdVdk=
X-Received: by 2002:a05:7300:6da8:b0:38a:cc6b:bba4 with SMTP id 5a478bee46e88-38acc6bbd10mr115621eec.26.1797835385330;
        Sun, 20 Dec 2026 22:43:05 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm23283106eec.6.2026.12.20.22.43.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:43:04 -0800 (PST)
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
	senozhatsky@chromium.org,
	baohua@kernel.org
Subject: [PATCH v8 07/10] crypto: acomp - Add bit to indicate segmentation support
Date: Sun, 20 Dec 2026 22:42:35 -0800
Message-Id: <20261221064238.7333-8-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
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

This patch adds segmentation support for compression.

Add a bit to the crypto_alg flags to indicate support for segmentation.
Also add a helper for acomp to test whether a given tfm supports
segmentation.

Co-developed-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 include/crypto/algapi.h             | 5 +++++
 include/crypto/internal/acompress.h | 5 +++++
 include/linux/crypto.h              | 3 +++
 3 files changed, 13 insertions(+)

diff --git a/include/crypto/algapi.h b/include/crypto/algapi.h
index 05deea9dac5e..7d406cfe5751 100644
--- a/include/crypto/algapi.h
+++ b/include/crypto/algapi.h
@@ -280,6 +280,11 @@ static inline bool crypto_tfm_req_virt(struct crypto_tfm *tfm)
 	return tfm->__crt_alg->cra_flags & CRYPTO_ALG_REQ_VIRT;
 }
 
+static inline bool crypto_tfm_req_seg(struct crypto_tfm *tfm)
+{
+	return tfm->__crt_alg->cra_flags & CRYPTO_ALG_REQ_SEG;
+}
+
 static inline u32 crypto_request_flags(struct crypto_async_request *req)
 {
 	return req->flags & ~CRYPTO_TFM_REQ_ON_STACK;
diff --git a/include/crypto/internal/acompress.h b/include/crypto/internal/acompress.h
index c50697b7052f..3020b670ce00 100644
--- a/include/crypto/internal/acompress.h
+++ b/include/crypto/internal/acompress.h
@@ -189,6 +189,11 @@ static inline bool crypto_acomp_req_virt(struct crypto_acomp *tfm)
 	return crypto_tfm_req_virt(&tfm->base);
 }
 
+static inline bool crypto_acomp_req_seg(struct crypto_acomp *tfm)
+{
+	return crypto_tfm_req_seg(&tfm->base);
+}
+
 void crypto_acomp_free_streams(struct crypto_acomp_streams *s);
 int crypto_acomp_alloc_streams(struct crypto_acomp_streams *s);
 
diff --git a/include/linux/crypto.h b/include/linux/crypto.h
index b7c97f1c47c9..78c699ac3f82 100644
--- a/include/linux/crypto.h
+++ b/include/linux/crypto.h
@@ -139,6 +139,9 @@
 /* Set if the algorithm cannot have a fallback (e.g., phmac). */
 #define CRYPTO_ALG_NO_FALLBACK		0x00080000
 
+/* Set if the algorithm supports segmentation. */
+#define CRYPTO_ALG_REQ_SEG		0x00100000
+
 /* The high bits 0xff000000 are reserved for type-specific flags. */
 
 /*
-- 
2.39.5

