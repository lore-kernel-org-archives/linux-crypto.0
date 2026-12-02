Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206084;
	b=bN8ZlObLU1d4HOkBmHEKOJikRkXqNm7LubpHo/zHlrOucuJFxkQbQZPiZ+aG8IseMuHx
	 Q1qdT5p4HiSvcqiYCNRFMpjECylEG7ee6XxXfqBVNxK3hsDOld7sGjzsygukxtjZYEkyS
	 CBuzwGJ7aMsa8eyBE+NUA1NWdlUA4HCS1Hd1rQLF0ONIkQT5ooIfl39ZbDZfaOfB1EX16
	 Z8aAS2irQJgLwqgTcStXNec8E29RruRAnfvLOj6Dhld8k4DOh2JgBeFKTR6MQ5WVM1uab
	 NOClbHmtLDs4Dfvlyf585XmAuo127h4YVVNOhj9HE9vCm5GQJeoOaKhUeZJyauWPQ1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cyu2YD+0JiTqu9p5NWdi6X2hohcRvSGgQozAHaYtXMQ=;
	b=AXzZ3v1WPXItlqmDpiq3UY3Ni8r0MDSQWThFF07GmVrSugBvO8iqBlq/51ASErGZf6Y/
	 Zs+IILcJuvEFeTICw1YvxeDCCZ15CylB/U6vAuPeovIO6vy8Cqrm4C/gPoch5kB7rTtvs
	 srLRkpIfKirQ8xiCMXc+i+e5coFZ3c6qQtuvZbVaMKab7JyslXdR5zEjEG6E5Go+AJhPw
	 YXOhFlkMuFgWGIFrEiajQUKeTZQfcGkXuAH4jUfOxNA4wbwLeY3cxazyY/6rXuqpi1J6+
	 UnaHzBkUYYsbno9NR8tTMXplCFrkt7XJ1l4lXf97eGEwRQUNQxm90wTKarQPa2TO2og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUjfViBN;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C5C60A6F50
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 10:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2C5C60A6F50
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUjfViBN
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so89978825e9.0
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 02:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206082; x=1796810882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cyu2YD+0JiTqu9p5NWdi6X2hohcRvSGgQozAHaYtXMQ=;
        b=jUjfViBNfFD731C+T/G22HFJs1aGTC+7/kH9f+H+DG5SI/zOLR2Ez+cl+paCyf/U96
         78XOwmljHreImXNfmYf/SMVfOyoHIbyn8ixhvIUuQugu4bmQwO9gUgW7EU9jIKDoUH2N
         dlxxr/O51qTKM4HNXRqynmzGmYIANCekbfdy2siqmN0SxT45nUM5oTdw1HhpcLjqCeWa
         bohH+nAFTrufdwowTlheaslPMiYjTcCjE3EGM5qJ33zX2jdOo2j9Kzuweiz/8muLU1r2
         Nbav7692CGucv3y9cT9CYCbIRtSu4Ykmuy+7R9cypLAEWldYCy3waJ+Ll5aZhh0InhFB
         it+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206082; x=1796810882;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cyu2YD+0JiTqu9p5NWdi6X2hohcRvSGgQozAHaYtXMQ=;
        b=isaaKuXBHs1HzPP94VMi4KzYuGQAhPLPTMj4gCy2dRLeSy3xWM0O7L1s83P9oQcO6y
         sy0a2pmaqCvPmu4Kxw4R4W7PyBR3jkPFNO8xy659gEMWXgwDuHerRJxoGqoGzGlbqSO5
         nZdlVltHmd90giIfqv8PLI7PxBBsbT94/CndW/RLwjOFNshE8iciFRdBqghpQnBF1bRW
         NBxy9VexmVARH2nRTxv87XfW05cXczSnNvq7L+GmF/TtAV62o5exQNKbuhKg0UXY1Nsq
         4YciWVmnTZRBxVyUO7gBi/RBQKTTBaxPkH+zvlP8f4UX/mSB+9EQLVO0COZs3G++uY85
         Qlig==
X-Gm-Message-State: APuU4Z+8MA7jUV+1kUr7WODd+PZ5eS8KsRMXuI9PZpCGR9+6DN4Mvnw+
	B/m88tQ172lcDEt16izegf0yRY7bJK8idHRvynpoypcyyfrC2TrV1C/3
X-Gm-Gg: AZFdTZcrWpANl521RYCvkvqX44wgHEwZ3w1sPZiz5qYG7+GlZ/UXqCCcRydDyixyFng
	irf4PKjqB0bEjH2cuyRBb1Esu6stgZLzidAI77Lp1LbUGekKIt8XFFiErkOjHuL1ENinz5bcYM3
	Zoa+/D20Pe4s9sdfuJTRPqNg3Uq494d5tMS6rIMjq4mHVIJ/umsE6WVDmIpt2qUb6pTZOra9X8s
	lzpy1QvI8Jg1V9rm0mqjmPh7rfRbxB4mGvqDt3O9BR/qkdd8O9pjylDXG+4R8uzOuyFLSpXXv/H
	qoRtMzOVj8s0vkDpxgjvNXcJDUThxTx/P9VAwnW4R+Zkpn0k3WkznVn2Eeg3GrB60Pi4IZYQOtM
	bGJkN53N/bpXdWEW07IY2uug6wVBV24vu4oxpBKtSu2bkCrCBvwYg9kRl7H/+pUViuUBgqCk0/I
	n7ev8n4UZ6/0fobL7Gl/RAsliJVaH8ehUZBuTu7xJLTBWBgRY/7jLqlT1Vt7I8LywYorttdxdZw
	WhtfLiSBdEdCUUcd1AF9xtS7sm/1+3EMQBGDiJPUQZNKkWUJbK4YgvwIeP2OQgm4UhP9qyQ5+qX
	VGKgOfqFEfpMhNcSoBHDt/y03BCAywijQcDcg6yT0kJt2g==
X-Received: by 2002:a05:600c:46cc:b0:4bb:69b3:2b42 with SMTP id 5b1f17b1804b1-4bb888277b3mr847408765e9.16.1796206081287;
        Wed, 02 Dec 2026 02:08:01 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:08:00 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v15 20/35] crypto: amlogic: drop unused field and stale includes
Date: Wed,  2 Dec 2026 11:06:59 +0100
Message-ID: <20261202100714.115460-21-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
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

Remove the unused meson_flow.keylen field, drop unused includes in the
cipher and core files, and fix stale kernel-doc field names.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c |  3 ---
 drivers/crypto/amlogic/amlogic-gxl-core.c   |  2 --
 drivers/crypto/amlogic/amlogic-gxl.h        | 10 +++-------
 3 files changed, 3 insertions(+), 12 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index 72892fdcd55d..c11ccbaf920d 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -9,9 +9,6 @@
  */
 
 #include <linux/crypto.h>
-#include <linux/delay.h>
-#include <linux/io.h>
-#include <crypto/scatterwalk.h>
 #include <linux/scatterlist.h>
 #include <linux/dma-mapping.h>
 #include <crypto/internal/skcipher.h>
diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 38b9645386ae..8ce3f6640753 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -19,9 +19,7 @@
 #include <linux/of.h>
 #include <linux/of_device.h>
 #include <linux/platform_device.h>
-#include <crypto/internal/skcipher.h>
 #include <crypto/internal/hash.h>
-#include <linux/dma-mapping.h>
 
 #include "amlogic-gxl.h"
 
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index 3f1ce6c05558..9c3df0d162b9 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -69,18 +69,16 @@ struct meson_desc {
 /*
  * struct meson_flow - Information used by each flow
  * @engine:	ptr to the crypto_engine for this flow
- * @keylen:	keylen for this flow operation
  * @complete:	completion for the current task on this flow
  * @irq:	IRQ number for amlogic-crypto
  * @t_phy:	Physical address of task
- * @tl:		pointer to the current ce_task for this flow
+ * @tl:		pointer to the current descriptor for this flow
  * @stat_req:	number of request done by this flow
  */
 struct meson_flow {
 	struct crypto_engine *engine;
 	struct completion complete;
 	int irq;
-	unsigned int keylen;
 	dma_addr_t t_phy;
 	struct meson_desc *tl;
 #ifdef CONFIG_CRYPTO_DEV_AMLOGIC_GXL_DEBUG
@@ -90,8 +88,8 @@ struct meson_flow {
 
 /*
  * struct meson_pdata - SoC series dependent data.
- * @reg_descs:	offset to descriptors register
- * @reg_status:	offset to status register
+ * @descs_reg:	offset to descriptors register
+ * @status_reg:	offset to status register
  * @setup_desc_cnt:	number of setup descriptor to configure.
  * @hasher_supported:	indecates whether hasher is supported.
  * @support_192bit_key:	indicates whether platform support AES 192-bit key
@@ -112,7 +110,6 @@ struct meson_pdata {
  * @flow:	flow to use in next request
  * @flow_cnt:	flow count for amlogic-crypto
  * @dbgfs_dir:	Debugfs dentry for statistic directory
- * @dbgfs_stats: Debugfs dentry for statistic counters
  */
 struct meson_dev {
 	void __iomem *base;
@@ -181,7 +178,6 @@ struct meson_hasher_req_ctx {
 
 /*
  * struct meson_hasher_tfm_ctx - context for a hasher TFM
- * @enginectx:		crypto_engine used by this TFM
  * @mc:			pointer to the private data of driver handling this TFM
  */
 struct meson_hasher_tfm_ctx {
-- 
2.47.3

