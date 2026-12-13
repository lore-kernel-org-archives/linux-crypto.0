Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154459;
	b=4rs/ay5QDtS69BB5yr1wQ73FNc92IOAxtXc86buKSMC2tkmzrhXnJGOyL4XTGPtG46Yi
	 e4dGbtf7qRd2tcFpEknMxj6ERbGzNBOBjB2n9XElSpx99O0tbfj8PWw2l7WOIsRTJRNGk
	 AJVnAVUMex7w1uIk2ISSHX/DQnF0amuCUckUXmgg7kTvBu1rKDV/xD9mMaioPORm7+hqG
	 fOvB0rJHXTmRbd/uTO/dH/ndkFxdHBZFFH9Vj3h6BpXE7HgwOkfXa9Plq/K5/tsH2flMP
	 h1+2vmGj875rDOebLUYhYIbkmvkBZGU5lQ3j4kEhLNN4yLsa8qs4UdMEf9v8N6Z0SKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c9uOwZKfFVIVZx2sUMbHZPqnHU8WOlylN62O6y+iotg=;
	b=jIMq8rkm1C8X8rimLhvA+OU2mUYjpZGTi4HYnduiK1P5KU6HlkHZw3qgZpWTr96mBTCD
	 TsdceSmLoUweprh5Y8WSSBp1s1fwZro2079Ev5YXmqBbQet6HSnHiS4jlRLJa/HuEY66t
	 DydNdRu6oEag/09aSg1o1Yl6haiRBbKNivq4TLuDk2BEHGa8Kw3yxnQcAzTrj5OXFvFdN
	 1xC9LjN865C3NjOFpoZhxVZfv077KLjPIKw2/LKGY7uvb7P5bKp5dXFHrqihPs+OMdBSj
	 NQQso47ULC+zkNIcslbhqgHpE9u8vsprwj5bX5QGkIvceXJzFdKG+K5gM+v8s49Lp0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VK1Q3cYk;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D359B606A31D
	for <linux-crypto@vger.kernel.org>; Sun, 13 Dec 2026 09:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D359B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VK1Q3cYk
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f03920c477so20013645ad.2
        for <linux-crypto@vger.kernel.org>; Sun, 13 Dec 2026 01:34:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797154458; x=1797759258; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c9uOwZKfFVIVZx2sUMbHZPqnHU8WOlylN62O6y+iotg=;
        b=VK1Q3cYkO26JzYgUKBzkEBp+yqDB+k3G6FVT+NRCvwCp+PfHirCUElvPI3ccLYo9n5
         bKymZZX5vBg8ZN3E6mVrrEn6BDblZuB9blG+72FKyA2/8LZJVd51DGhF+8wzifKVGl6V
         UC2sLHl8Zu3M9cGRMmFw56yzl4hSRAqiOeBhV+9RhsWrEGMXtNE4FdK615R0FALPZkdM
         gYOd4gUsNX53Zh4bz9s6Hn/pLd7leAyEpiAT9S291Ztmwo4zpNLPBarIxd4e0ydTScRq
         UGOJs0g1aLcC7v0O4AawILMpnbnnVkyPOcLhi/6/woc9Xn6oQkFFAD2olXrwOBB/bOX2
         ORmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797154458; x=1797759258;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c9uOwZKfFVIVZx2sUMbHZPqnHU8WOlylN62O6y+iotg=;
        b=bSQQAN4DIJAOiS95Gl7ystfHPEU8JyZnywf0dXg0gy6ZjKdNnjS+YO2LCU4h1a6THF
         11/Yjgz8h83XMpw1A41+cRWawHhRYhRxjwXlSM9VqVn6RtuxX5hMaLR60O441x9b06Xm
         XXvK5KmTjKuIKOkP4BoJ8Motlmu0DUfk/ZUYhce5MJaroZsDHv3ErMzHduZAuHWeWkKW
         MQI7Yue9KlQwh2MRuyuX82jANHsxP8a5boYP5po7KH3agBIGW/tsLP6A2CF+kePy5Qdj
         mWr3VmHycucQpTuopu9Mfc/Qdci1PotTSwfcpUbzQ7bLasguTTfoNR+miqYIWP0V5Zbx
         MB0Q==
X-Gm-Message-State: AB4q+uFu5+CQEqJkIBc7FW5E8DjXRgJhHFAc5mMNK7u2T2zO2E48N+Z8
	Wfl0K6QXN/Rw0PxWHEzARdfbYU71YBNpeStLEVCiLHo/R0QpPlWefzb5
X-Gm-Gg: AZFdTZdW7ifQAa17rAzNK2BoXOQVoSgC74D+kPNr5xko05fxY0zJR6KY/t5p7lciq1J
	cwDaAa0q6rmQspXlBAo9kppCujG+Kuvzj7oLxDYe29eeiBX6W4ThDce4v+X0o9c3KPQSLxZeqGJ
	PZ+cG787yIhyUs9Y3yUL6jTjJDh9BItKECQoEjR3QGFYy7pfB3NIY/bQ4c+Qtz9DPVjOEyMTXSV
	TAjd5IUajOtJLUG0kVEjBA1Wgy8nD8DExBaoQDZo0N2qMQG1zEWpw/e1ogg9GRdIsoxT5ul3SkZ
	41dplwboWZhpubAvNz+icq+ABH//tBCqJRprg/2jGJH/5TLYPKcTa7WnZA8OSwJ40gz1wt4MCxE
	l/BM69X1zbIzRMbBHYMpeHsFH8GRTsKjx9LvnVUlvg16OBSmcSJi9MFTILP5uUUEHVzr2NSHzbc
	deP9xfYh+EGQ0SoSAMMC+NqdlDSIimajye9JplF4FMH55jV2VcZn+D+5df2BVqpRRawToSysvn5
	h5MLTmfBgDht5c1x00Is9zhCZdUgoSkrtRJr8eVFjC2tS1i6cj9A+983xu+fj1Yg/IDruzZQRzk
	TLXd9WoSvAT4AEuLYXpwpdnImyDjbTdwPLsQcu24XARajdsxeXmHRGT9/avZoeCzvSYggIzcZ8r
	F3DGIa/s/zwkIbasRJfF+PghzQ7kt0FTHa+IHVCjrYrAxkYbzdq6FrBNcbL8RqC6fc9JMVROrWd
	NYUZ30OpBhb/rwfQhFRi7IxJ4UVfDZaSMGut+nRRyQChiLPEbc/iaz1g3GTXEZvUbvZcIFkH2vI
	nT+mf90
X-Received: by 2002:a17:90b:4d8e:b0:3b1:82fb:7e03 with SMTP id 98e67ed59e1d1-3b8e9fe23d1mr2211758a91.11.1797154458133;
        Sun, 13 Dec 2026 01:34:18 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc42d334sm5782898a91.3.2026.12.13.01.34.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:34:16 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH v3 5/7] crypto: amcc - fix the DMA mappings of the source and destination
Date: Sun, 13 Dec 2026 01:33:58 -0800
Message-ID: <20261213093400.3369899-6-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213093400.3369899-1-rosenp@gmail.com>
References: <20261213093400.3369899-1-rosenp@gmail.com>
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

crypto4xx_build_pd() maps every source segment with dma_map_page(),
but the mappings are never unmapped. The destination is mapped
DMA_TO_DEVICE and unmapped DMA_FROM_DEVICE with a different length,
and none of the mappings are checked for errors. The non-coherent
4xx DMA ops make this mostly harmless today, but it leaks mappings
on any setup that tracks them, and CONFIG_DMA_API_DEBUG reports all
of it.

Map the source with dma_map_sg() and the destination with
DMA_FROM_DEVICE before any ring descriptor is reserved, so a mapping
failure has nothing to give back, and record the mappings in the
pd_uinfo so the completion path unmaps exactly what was mapped. The
busy and ring-full error paths unmap them again, with
DMA_ATTR_SKIP_CPU_SYNC, as the engine never saw the buffers.

A request with no data now completes right away, as there is nothing
to map.

Fixes: 049359d65527 ("crypto: amcc - Add crypt4xx driver")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/crypto/amcc/crypto4xx_core.c | 126 +++++++++++++++++----------
 drivers/crypto/amcc/crypto4xx_core.h |   4 +
 2 files changed, 85 insertions(+), 45 deletions(-)

diff --git a/drivers/crypto/amcc/crypto4xx_core.c b/drivers/crypto/amcc/crypto4xx_core.c
index 31f544f806cf..fae400ca27d2 100644
--- a/drivers/crypto/amcc/crypto4xx_core.c
+++ b/drivers/crypto/amcc/crypto4xx_core.c
@@ -477,6 +477,25 @@ static void crypto4xx_copy_pkt_to_dst(struct crypto4xx_device *dev,
 	}
 }
 
+static void crypto4xx_unmap(struct crypto4xx_device *dev,
+			    struct scatterlist *src, int src_nents,
+			    dma_addr_t dst_dma, u32 dst_len,
+			    unsigned long attrs)
+{
+	if (dst_len)
+		dma_unmap_page_attrs(dev->core_dev->device, dst_dma, dst_len,
+				     DMA_FROM_DEVICE, attrs);
+	dma_unmap_sg_attrs(dev->core_dev->device, src, src_nents,
+			   DMA_TO_DEVICE, attrs);
+}
+
+static void crypto4xx_unmap_pd(struct crypto4xx_device *dev,
+			       struct pd_uinfo *pd_uinfo)
+{
+	crypto4xx_unmap(dev, pd_uinfo->src_va, pd_uinfo->src_nents,
+			pd_uinfo->dst_dma, pd_uinfo->dst_len, 0);
+}
+
 static void crypto4xx_ret_sg_desc(struct crypto4xx_device *dev,
 				  struct pd_uinfo *pd_uinfo)
 {
@@ -501,18 +520,14 @@ static void crypto4xx_cipher_done(struct crypto4xx_device *dev,
 				     struct ce_pd *pd)
 {
 	struct skcipher_request *req;
-	struct scatterlist *dst;
 
 	req = skcipher_request_cast(pd_uinfo->async_req);
 
-	if (pd_uinfo->sa_va->sa_command_0.bf.scatter) {
+	crypto4xx_unmap_pd(dev, pd_uinfo);
+
+	if (pd_uinfo->sa_va->sa_command_0.bf.scatter)
 		crypto4xx_copy_pkt_to_dst(dev, pd, pd_uinfo,
 					  req->cryptlen, req->dst);
-	} else {
-		dst = pd_uinfo->dest_va;
-		dma_unmap_page(dev->core_dev->device, pd->dest, dst->length,
-			       DMA_FROM_DEVICE);
-	}
 
 	if (pd_uinfo->sa_va->sa_command_0.bf.save_iv == SA_SAVE_IV) {
 		struct crypto_skcipher *skcipher = crypto_skcipher_reqtfm(req);
@@ -541,14 +556,12 @@ static void crypto4xx_aead_done(struct crypto4xx_device *dev,
 	u32 icv[AES_BLOCK_SIZE];
 	int err = 0;
 
-	if (pd_uinfo->sa_va->sa_command_0.bf.scatter) {
+	crypto4xx_unmap_pd(dev, pd_uinfo);
+
+	if (pd_uinfo->sa_va->sa_command_0.bf.scatter)
 		crypto4xx_copy_pkt_to_dst(dev, pd, pd_uinfo,
 					  pd->pd_ctl_len.bf.pkt_len,
 					  dst);
-	} else {
-		dma_unmap_page(dev->core_dev->device, pd->dest, dst->length,
-				DMA_FROM_DEVICE);
-	}
 
 	if (pd_uinfo->sa_va->sa_command_0.bf.dir == DIR_OUTBOUND) {
 		/* append icv at the end */
@@ -655,7 +668,9 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
 	unsigned int nbytes = datalen;
 	size_t offset_to_sr_ptr;
 	u32 gd_idx = 0;
-	int tmp;
+	dma_addr_t dst_dma = 0;
+	u32 dst_len = 0;
+	int src_nents, nmapped, i, rc;
 	bool is_busy, force_sd;
 
 	/*
@@ -674,15 +689,16 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
 		|| req_sa->sa_command_1.bf.crypto_mode9_8 == CRYPTO_MODE_OFB)
 		&& (datalen % AES_BLOCK_SIZE);
 
+	/* Nothing to process; there is nothing to map either. */
+	if (!(assoclen + datalen))
+		return 0;
+
 	/* figure how many gd are needed */
-	tmp = sg_nents_for_len(src, assoclen + datalen);
-	if (tmp < 0) {
+	src_nents = sg_nents_for_len(src, assoclen + datalen);
+	if (src_nents < 0) {
 		dev_err(dev->core_dev->device, "Invalid number of src SG.\n");
-		return tmp;
+		return src_nents;
 	}
-	if (tmp == 1)
-		tmp = 0;
-	num_gd = tmp;
 
 	if (assoclen) {
 		nbytes += assoclen;
@@ -702,6 +718,27 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
 		}
 	}
 
+	/*
+	 * Map the buffers before reserving any descriptors, so a mapping
+	 * failure has nothing to give back to the rings.
+	 */
+	nmapped = dma_map_sg(dev->core_dev->device, src, src_nents,
+			     DMA_TO_DEVICE);
+	if (!nmapped)
+		return -ENOMEM;
+	num_gd = nmapped == 1 ? 0 : nmapped;
+
+	if (!num_sd) {
+		dst_len = min(datalen, dst->length);
+		dst_dma = dma_map_page(dev->core_dev->device, sg_page(dst),
+				       dst->offset, dst_len, DMA_FROM_DEVICE);
+		if (dma_mapping_error(dev->core_dev->device, dst_dma)) {
+			dma_unmap_sg(dev->core_dev->device, src, src_nents,
+				     DMA_TO_DEVICE);
+			return -ENOMEM;
+		}
+	}
+
 	/*
 	 * The follow section of code needs to be protected
 	 * The gather ring and scatter ring needs to be consecutive
@@ -729,25 +766,23 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
 			((PPC4XX_NUM_PD * 15) / 16);
 
 		if (is_busy) {
-			spin_unlock_irqrestore(&dev->core_dev->lock, flags);
-			return -EBUSY;
+			rc = -EBUSY;
+			goto err_unlock;
 		}
 	}
 
+	rc = -EAGAIN;
 	if (num_gd) {
 		fst_gd = crypto4xx_get_n_gd(dev, num_gd);
-		if (fst_gd == ERING_WAS_FULL) {
-			spin_unlock_irqrestore(&dev->core_dev->lock, flags);
-			return -EAGAIN;
-		}
+		if (fst_gd == ERING_WAS_FULL)
+			goto err_unlock;
 	}
 	if (num_sd) {
 		fst_sd = crypto4xx_get_n_sd(dev, num_sd);
 		if (fst_sd == ERING_WAS_FULL) {
 			if (num_gd)
 				dev->gdr_head = fst_gd;
-			spin_unlock_irqrestore(&dev->core_dev->lock, flags);
-			return -EAGAIN;
+			goto err_unlock;
 		}
 	}
 	pd_entry = crypto4xx_get_pd_from_pdr_nolock(dev);
@@ -756,8 +791,7 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
 			dev->gdr_head = fst_gd;
 		if (num_sd)
 			dev->sdr_head = fst_sd;
-		spin_unlock_irqrestore(&dev->core_dev->lock, flags);
-		return -EAGAIN;
+		goto err_unlock;
 	}
 	spin_unlock_irqrestore(&dev->core_dev->lock, flags);
 
@@ -774,6 +808,10 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
 	pd_uinfo->num_gd = num_gd;
 	pd_uinfo->num_sd = num_sd;
 	pd_uinfo->dest_va = dst;
+	pd_uinfo->src_va = src;
+	pd_uinfo->src_nents = src_nents;
+	pd_uinfo->dst_dma = dst_dma;
+	pd_uinfo->dst_len = dst_len;
 	pd_uinfo->async_req = req;
 
 	if (iv_len)
@@ -800,28 +838,22 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
 		sa->sa_command_0.bf.gather = 1;
 		/* walk the sg, and setup gather array */
 
-		sg = src;
-		while (nbytes) {
-			size_t len;
+		for_each_sg(src, sg, nmapped, i) {
+			u32 len = min(sg_dma_len(sg), nbytes);
 
-			len = min(sg->length, nbytes);
-			gd->ptr = dma_map_page(dev->core_dev->device,
-				sg_page(sg), sg->offset, len, DMA_TO_DEVICE);
+			gd->ptr = sg_dma_address(sg);
 			gd->ctl_len.len = len;
 			gd->ctl_len.done = 0;
 			gd->ctl_len.ready = 1;
-			if (len >= nbytes)
+			nbytes -= len;
+			if (!nbytes)
 				break;
 
-			nbytes -= sg->length;
 			gd_idx = get_next_gd(gd_idx);
 			gd = crypto4xx_get_gdp(dev, &gd_dma, gd_idx);
-			sg = sg_next(sg);
 		}
 	} else {
-		pd->src = (u32)dma_map_page(dev->core_dev->device, sg_page(src),
-				src->offset, min(nbytes, src->length),
-				DMA_TO_DEVICE);
+		pd->src = sg_dma_address(src);
 		/*
 		 * Disable gather in sa command
 		 */
@@ -838,10 +870,7 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
 		 */
 		pd_uinfo->first_sd = 0xffffffff;
 		sa->sa_command_0.bf.scatter = 0;
-		pd->dest = (u32)dma_map_page(dev->core_dev->device,
-					     sg_page(dst), dst->offset,
-					     min(datalen, dst->length),
-					     DMA_TO_DEVICE);
+		pd->dest = dst_dma;
 	} else {
 		dma_addr_t sd_dma;
 		struct ce_sd *sd = NULL;
@@ -898,6 +927,13 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
 	writel(0, dev->ce_base + CRYPTO4XX_INT_DESCR_RD);
 	writel(1, dev->ce_base + CRYPTO4XX_INT_DESCR_RD);
 	return is_busy ? -EBUSY : -EINPROGRESS;
+
+err_unlock:
+	spin_unlock_irqrestore(&dev->core_dev->lock, flags);
+	/* The engine never saw the buffers, so there is nothing to sync. */
+	crypto4xx_unmap(dev, src, src_nents, dst_dma, dst_len,
+			DMA_ATTR_SKIP_CPU_SYNC);
+	return rc;
 }
 
 /*
diff --git a/drivers/crypto/amcc/crypto4xx_core.h b/drivers/crypto/amcc/crypto4xx_core.h
index 294a57b77733..cdd40bb7d254 100644
--- a/drivers/crypto/amcc/crypto4xx_core.h
+++ b/drivers/crypto/amcc/crypto4xx_core.h
@@ -65,6 +65,10 @@ struct pd_uinfo {
 	struct sa_state_record *sr_va;	/* state record for shadow sa */
 	u32 sr_pa;
 	struct scatterlist *dest_va;
+	struct scatterlist *src_va;	/* DMA mapped source */
+	int src_nents;
+	dma_addr_t dst_dma;		/* DMA mapped destination */
+	u32 dst_len;			/* 0 if the scatter ring is used */
 	struct crypto_async_request *async_req; 	/* base crypto request
 							for this packet */
 };
-- 
2.56.1

