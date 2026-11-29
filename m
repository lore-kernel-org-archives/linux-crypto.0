Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795942592;
	b=Gqj6gih3wvNw0fpTdoAI3eC/EPdIzdfeZ9mMVjqA1c0zjBUlyQKXbzTZTC47Hd53KigK
	 7t59ahq9BrO9F5BpkjlK1Ki5FOg4SdidjAnNzPe9xCUSjdGHV1N8EfRVSW+QFOyeIzqJo
	 zvmGgJyFwQRgd+BsnrLd2nOQq8TWQgU19FVOfgZ2C8NSN8Tg535ke4Mj6JmTaMYXTSnDw
	 IZPOWlCJAKAJQVZ8UlsM8jRKc/fpEYQfpP902IZyblDsJ2Ruzk42XVT5yzZgAt5By+m2s
	 JaRfHkfAEgVdEdfTmVZPbmyOMX59rFAIEnZzBIx4Zl779hG09drr8zKkK8tSexiO5bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795942592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cY0CGWUkBKcmhdmuvv0TqYf1dFcGMAkxpxoY5IqNWwI=;
	b=myvFbc0awF2PE+Uso+F0NN52grW9gOX8Cneicm9L6V3qzjMIJdIT1zpPAqHOXQg75/Lv
	 cpcc0h/+VvQ/OrjcEoex9me1NCSSzrQhAyfNVUVN9qQyrqa++7HoFaj3LMaPY7344/W0s
	 M0GU4cCadvLKLstaL8xnj3JJUrGIDSgO4dNHN/Ddm9VCbUpAZEST2p2EwK0q+yoCE1251
	 4bxijOiw2flNW8Z15W9aZ32cpQP2Xgp+Tafm+uboXQTIOUZ4DEy4P/LkmMH8LTJeL6Jcs
	 wQ9MVbZnJmMdbn4UYt6EDctwY8rvb3ZG7gGNt41KZ6h20DG8zVqI+4hzEiPCXBfA77A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AbYACgMO;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD0E606A6A1
	for <linux-crypto@vger.kernel.org>; Sun, 29 Nov 2026 08:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CD0E606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AbYACgMO
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0458cc9easo73874115ad.3
        for <linux-crypto@vger.kernel.org>; Sun, 29 Nov 2026 00:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795942592; x=1796547392; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cY0CGWUkBKcmhdmuvv0TqYf1dFcGMAkxpxoY5IqNWwI=;
        b=AbYACgMOVmQGHGeD+t/Ftp4hu3X5h902DV9xqad7mXE9mFszYypznAy/se7o9HkOKt
         5eUI2XHQuYXcUspYUBTftlJNiFlZbuyEShzpF15T983LQiB7LcgdFms1CGVN4Qh7XkA0
         8N2zYQcY95dpdJCeq3KRtrSYDZfQsYK8MFuHJ1cYcISbFHb5oNb5XkvR4nNWvgKHGtB9
         4la06+LRzErnx/6NZVD9WCckUpLTWWe/H9ldO+efyCnFBrVSCp7wvY3iOanVz6QS4fhx
         7nnKryYqAU+310ALDrBx0XQh7UyK/f0y91V21aplvOdSWOPiyMlP35NRDsY5A4Bgx+vM
         oq0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795942592; x=1796547392;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cY0CGWUkBKcmhdmuvv0TqYf1dFcGMAkxpxoY5IqNWwI=;
        b=hNUWddFj9DOjhsEkujuV3fJylLBtjBbqoqsB2hLRogO05FzH8qbV8UDicRZ/pnIZFV
         NP3JECpeYdfr6fuv1ckWJSrEge5A7IGBKw1NsZhDTUa6lvh77qcSZvJD5WcxMeRHrJhV
         cHaM7p/RJkkAIM3itOXcCDyhnJ3vrIAfl04SDH7XjOu0BBcjRTA9IZD2uZgL17MqejkT
         Tmiy6F30IhDYCQ3umUVxqWeqh5gNEPPA3nuW9j5iFBwSjSXQE3dbNqO8ybYrjprMCy6d
         zZcZRx1kkzPc4BUh7ZKOKRmuD5K6BUWNRsbB/UiCrNMlxFrdxk1V0kt1vi+ohBLvRljN
         K40Q==
X-Forwarded-Encrypted: i=1; AL+hErGdQgdBoMHkFPe+ie9iwAt2bCJIWXUtWNy+7Zu8TEo4Omn9rZ6GTmPHbyqnK4OPzTM8bwxumaSwdwj6uwA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zeGEQmqOm2nesVX4gSVqO6NbFoHDomVDid3rBpG/pPYIYcmEb
	+rV1yMtqsRv1ZaDOrvz+g52wxB0nwTZbU+rwLswzkMDdiTekxl1D/AHkUfCvTaog2/8=
X-Gm-Gg: AZFdTZeCX36ccC9zMKtURjrwfaXtAbFtgTrg3c9gcCYG042th6ALbAk0Pf9sMkFL4SH
	7hoLutUlx8se/3ly6SB7m8Zo6gjEoJvx4Qh/l0yw7RPe+tc2JCUB4pSra9Gyx77t6ZS3XyvJ0pH
	PFYq6P4gjjx1sKnpDtgZRPQvEPeuTDPWKqsm/UK1hiuO7gijTXxhbtU+SEdPJBp/IC+hx3Svuch
	NJKQFINt+aNUPoSRQnKX5h2iVItjzLajuYKoyP+lkowLJCp6h86ig1NOSEXLzCKEqx6XMKPd0I6
	eqwiA4GTc+7WKg0F7jbSizrmegRNc9VYrH1xHduGFXltLA7hOeer7HO4J8ncKFTwNNMmj2RAxQq
	XQtmxg1qqXbKy3Qxoyb0dvpew+vilVQq4Wi/0lluJZ+4p/iQMfMQIvgvQI21HtutGUerUUnMcwX
	RadBYt2PM8QESg3YE9RwRETDqy1hNKcNXiw84zlXiCmf8YUWuzBGfS2IkQroXRWYDEPMuHTj1Vg
	XMlxR+F4ub/dkEuDHk1LAHwXYia3E33OhtG9utuy/d/kuLlzTiP5zLLnwJRjCcvkvNL/wsxH6I6
	dJxObRYiuh37bWWmwwtgx5ESA19y/DmM3DYeDw+FdN2bqp+X4w1CwgSReTwne4uWUlia+FzyE7n
	2J7mGXQLyEhMzoK0xdCy7RZAgC4/tPQSrBrN45yezdHiRJ7kqwrd0r+9HV4rSg3F2kUdw9ktmN9
	/vdlAN
X-Received: by 2002:a17:902:ef45:b0:2e8:7686:4d46 with SMTP id d9443c01a7336-2f03f1b8118mr312849155ad.34.1795942591569;
        Sun, 29 Nov 2026 00:56:31 -0800 (PST)
Received: from localhost.localdomain ([2601:1c2:4100:453:29cf:2f71:51d4:4a57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c2091sm144767735ad.20.2026.11.29.00.56.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 00:56:31 -0800 (PST)
From: Jack Wallner <jackwallner@gmail.com>
To: Kees Cook <kees@kernel.org>
Cc: linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Srujana Challa <schalla@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	linux-crypto@vger.kernel.org
Subject: [PATCH 2/8] crypto: nitrox, octeontx, octeontx2 - Use ALIGN() on DMA addresses
Date: Sun, 29 Nov 2026 00:56:04 -0800
Message-ID: <20261129085612.22266-3-jackwallner@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129085612.22266-1-jackwallner@gmail.com>
References: <20261129085612.22266-1-jackwallner@gmail.com>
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

PTR_ALIGN() is meant for pointers. nitrox_cmdq_init(),
copy_ucode_to_dma_mem() and otx2_cpt_alloc_instruction_queues() pass it
a dma_addr_t. That compiles because PTR_ALIGN() casts its argument to
unsigned long and back.

A later patch in this series makes PTR_ALIGN() do pointer arithmetic on
its argument so that the compiler can keep track of the object size,
and documents that the argument has to be a pointer. Use ALIGN() for
these addresses, which works in the type of its argument.

No functional change: all three drivers depend on 64BIT, where both
macros give the same value.

Compile tested only.

The change and this changelog were written by an AI coding assistant
(Claude, run in Claude Code) at my direction. See the cover letter for
how it was used and tested.

Signed-off-by: Jack Wallner <jackwallner@gmail.com>
---
 drivers/crypto/cavium/nitrox/nitrox_lib.c         | 2 +-
 drivers/crypto/marvell/octeontx/otx_cptpf_ucode.c | 2 +-
 drivers/crypto/marvell/octeontx2/otx2_cptlf.h     | 3 +--
 3 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/crypto/cavium/nitrox/nitrox_lib.c b/drivers/crypto/cavium/nitrox/nitrox_lib.c
index d35303857..e40fcebb3 100644
--- a/drivers/crypto/cavium/nitrox/nitrox_lib.c
+++ b/drivers/crypto/cavium/nitrox/nitrox_lib.c
@@ -33,7 +33,7 @@ static int nitrox_cmdq_init(struct nitrox_cmdq *cmdq, int align_bytes)
 	if (!cmdq->unalign_base)
 		return -ENOMEM;
 
-	cmdq->dma = PTR_ALIGN(cmdq->unalign_dma, align_bytes);
+	cmdq->dma = ALIGN(cmdq->unalign_dma, align_bytes);
 	cmdq->base = cmdq->unalign_base + (cmdq->dma - cmdq->unalign_dma);
 	cmdq->write_idx = 0;
 
diff --git a/drivers/crypto/marvell/octeontx/otx_cptpf_ucode.c b/drivers/crypto/marvell/octeontx/otx_cptpf_ucode.c
index c66cd3229..0cac7f104 100644
--- a/drivers/crypto/marvell/octeontx/otx_cptpf_ucode.c
+++ b/drivers/crypto/marvell/octeontx/otx_cptpf_ucode.c
@@ -853,7 +853,7 @@ static int copy_ucode_to_dma_mem(struct device *dev,
 		return -ENOMEM;
 	}
 	ucode->align_va = PTR_ALIGN(ucode->va, OTX_CPT_UCODE_ALIGNMENT);
-	ucode->align_dma = PTR_ALIGN(ucode->dma, OTX_CPT_UCODE_ALIGNMENT);
+	ucode->align_dma = ALIGN(ucode->dma, OTX_CPT_UCODE_ALIGNMENT);
 
 	memcpy((void *) ucode->align_va, (void *) ucode_data +
 	       sizeof(struct otx_cpt_ucode_hdr), ucode->size);
diff --git a/drivers/crypto/marvell/octeontx2/otx2_cptlf.h b/drivers/crypto/marvell/octeontx2/otx2_cptlf.h
index 1b9f75214..c71647c46 100644
--- a/drivers/crypto/marvell/octeontx2/otx2_cptlf.h
+++ b/drivers/crypto/marvell/octeontx2/otx2_cptlf.h
@@ -178,8 +178,7 @@ static inline int otx2_cpt_alloc_instruction_queues(
 
 		/* Align pointers */
 		iq->vaddr = PTR_ALIGN(iq->vaddr, OTX2_CPT_INST_Q_ALIGNMENT);
-		iq->dma_addr = PTR_ALIGN(iq->dma_addr,
-					 OTX2_CPT_INST_Q_ALIGNMENT);
+		iq->dma_addr = ALIGN(iq->dma_addr, OTX2_CPT_INST_Q_ALIGNMENT);
 	}
 	return 0;
 
-- 
2.43.0

