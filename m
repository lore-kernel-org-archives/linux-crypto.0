Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029362;
	b=j9amoLQ8h7CzsZO32tkcsRSUCztMgxOdXNiUu4nZ2l4vmeFdY7HKVezxwsMeZyjCIG19
	 0+lB3DdVMoFLdxc5wfqhcVEmHKx8/yrwy8NGBsxHYIg/iSh+XdbSiWbrKiThYfV7zw3Nl
	 agUUilZSsP7xzw5M9S87hOtLpeT3doAVg/2EeyKhwlhOObuwwSr8/Z6jyC+DLNb+5iful
	 o1VMnMmqMsBHXJCli51uSlDs/3eSDf1GOJcY99IUAIAwwNTR0ZIqbAWhXeZfZ+CQzjkWC
	 aFJ8nDZwj3YyJBSYQhUOqC/P0+ewujbkSVbTVzacQGoUtVGROAExVTnwVsIyaQuQ3lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6c43XP0N5zQm5jzIU2Pjk/XzOlBF7k23PCuBuJ/r73k=;
	b=r02rgvRfCjdY0b3mPPzue60VF6UjlVNfutDUFzElZa6UnVqtfHmRvmdaACDGjv8dmLFn
	 SSJsBHJ4yqdzR6A5whpDSyZk+ALctKyXDzhWWNaqjpj1d8LEaNJqMrsK+gEDkn57EsHw6
	 EN0NKlzW27nXwMoYKcH6aAwhvtxkxmRcOGm68NpU5SB85g9wFosrpCXuXlH5Df8owx0X0
	 HYjhknjk74kMykeaZl92iSh+DOVAatxd1kxwUpKXLrn2tkv2WrOzSOZbPrNo8iQKYZiyc
	 +ObECFETY5enaeXL/oTadYIC99iPe7azkkZ5gQrArrrkQxgqh4OZAtMMiFL+pmk7Nlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="t/H1c1Jt";
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E91A8606A6A8
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 22:49:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E91A8606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t/H1c1Jt
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so1002539b3a.3
        for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 14:49:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797029361; x=1797634161; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6c43XP0N5zQm5jzIU2Pjk/XzOlBF7k23PCuBuJ/r73k=;
        b=t/H1c1JtmS57WK/uKRadh3vQzE8ZV7pJ8RI3klk6OwueyaQ/mDMzUf9XhITfoxc9Us
         Y0wckFqoBYcv9XdJLioW/4TaZP7++Sb+hbMt4HwougKftpUESr+/QtidIuh+UBICytV0
         kjv/p605uow+udiA+rpUuKT5B0bkJ810f7wvPcVhdBdkJkkU0+suPSiwpoazVvxQATKz
         yTVNAe6/Ja8qk8hvtRFtI7rNnmhp1bn9vMyBeYCD07m/CHEC7yfGRPenLHMhmnsosXAo
         /Olfie6BbKn5+FBjA7T5WSS6pCBE4J0NI9PMnVBaasgjvFfLnPbpiplrE/zxKi2InYYA
         XOsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797029361; x=1797634161;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6c43XP0N5zQm5jzIU2Pjk/XzOlBF7k23PCuBuJ/r73k=;
        b=fmfMwI6s3XY8jO1K2Pr+C2uKkA7JPA+YBO0ZhCrWYBK947nIMv3+Q6N96yHiQfWO6C
         kRCZBjZedrTkA+NUYxbyqnupNre5l8pkheeydvOrbDSlSEwh9sRiv0YktZhW02gbAEqa
         WwkAK3XZlCrGOM1Tmk1C8wlA7RD8exvca3q+USyaacm49o8K/maEHL5RbI8hFvYEsoxQ
         vlF9qjyioziN0MxgeoZ9GBhr0Tc1vjDC9eare2WAJ2wEGLGxGdlzysDeqoe6H1oluOyH
         Q11f1RZOrmQyerUh41Z/gOfklYxIJODRqAmkyxhmVfQZmnV208Id9RNcxQ9djUPMtBZZ
         rh+A==
X-Gm-Message-State: AB4q+uEOB++XfDxE9jlaAoaDb55m9JdiCLY/FaJxYZUN9Ey8kxc3YjPN
	BfzfbOE1gQQ+zIMOaH5J1EWI6ccLNFKiiJocEJ4QCibA+zXkwb1MUL9d
X-Gm-Gg: AZFdTZeUB0So/iMirSh/tjrl5ijKx0gFhk8qj4IB2AGFmEkKcZ843ZdKv7FK45t8j5Q
	pmSo4KH67LMosUgpJR/2N4OK0Me4PRi/sZxIxAcM9GWROv+9wV8ZcJXtsRyBjy0Qg1AS1OXqCFJ
	fkei+hw/E2Q4RGI1A0b7ShgGXLsg38UO03Um5PcvvsFMqxls7fJ4aP88d+pVfnH5R7OGkdvPLls
	MtD7GuQQzE4mhBvRvY5Uo18aE336C+IM8VKJPzehCQ8udg0EysIMKzAY/+NpIgVs8ctnW+tiQz3
	rDd8/f52b1UTiy/LvuMNiSz5GgtOPUSMYNLXeBSuA8cPo3iaSAItlkTv5YwsVQIkAxU5rKt0Srx
	MIxFqIbg7L8C8llNmSgSgOW8mwSMLrbg8dJuxFj/qb6t3Uzj4t2jf9n05lhFu0fMvvEbJYA7jI6
	Nmy8Et17iAETwK6+pStCkpwdcfc7rNLocXQnpaZYLNihQscP9uii4Tvl5D55lTEH/tXSTBj/TPS
	XhLHpYwaVJtd+JUHDVsgDOM+GBOEzsoJHne2GCsuDsjHpwmeskFmPo3T4vljUJXwVR5aMlSEWzR
	r5F4Dj4lhElg/7t/ySfauq4EzwgDCzO7kwYFWOaikzmZkeUG3H04Oc3S/zeeudIqs+34Irj3wrW
	LlKDLMSAQ6uVwzez5XVVE8up71IDPxEXJg/sv12m5rfaj/yVz0s6uueE9CjelEEBuq3P0gMDVD0
	LPlkkffxBF8+DdWKXVq/yf4jy5EsrHzY24ry31DedRiyw86whbPlmKz0jMYVU=
X-Received: by 2002:a05:6a00:908e:b0:8e2:4cfb:d154 with SMTP id d2e1a72fcca58-8e7c8766b05mr4264316b3a.29.1797029361139;
        Fri, 11 Dec 2026 14:49:21 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f28459efsm2613109b3a.52.2026.12.11.14.49.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:49:20 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH v2 5/7] crypto: amcc - fix the DMA mappings of the source and destination
Date: Fri, 11 Dec 2026 14:48:57 -0800
Message-ID: <20261211224859.570943-6-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211224859.570943-1-rosenp@gmail.com>
References: <20261211224859.570943-1-rosenp@gmail.com>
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
busy and ring-full error paths unmap them again.

A request with no data now completes right away, as there is nothing
to map.

Fixes: 049359d65527 ("crypto: amcc - Add crypt4xx driver")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/crypto/amcc/crypto4xx_core.c | 122 +++++++++++++++++----------
 drivers/crypto/amcc/crypto4xx_core.h |   4 +
 2 files changed, 81 insertions(+), 45 deletions(-)

diff --git a/drivers/crypto/amcc/crypto4xx_core.c b/drivers/crypto/amcc/crypto4xx_core.c
index cb4ba971957a..c56298ad3a8f 100644
--- a/drivers/crypto/amcc/crypto4xx_core.c
+++ b/drivers/crypto/amcc/crypto4xx_core.c
@@ -477,6 +477,23 @@ static void crypto4xx_copy_pkt_to_dst(struct crypto4xx_device *dev,
 	}
 }
 
+static void crypto4xx_unmap(struct crypto4xx_device *dev,
+			    struct scatterlist *src, int src_nents,
+			    dma_addr_t dst_dma, u32 dst_len)
+{
+	if (dst_len)
+		dma_unmap_page(dev->core_dev->device, dst_dma, dst_len,
+			       DMA_FROM_DEVICE);
+	dma_unmap_sg(dev->core_dev->device, src, src_nents, DMA_TO_DEVICE);
+}
+
+static void crypto4xx_unmap_pd(struct crypto4xx_device *dev,
+			       struct pd_uinfo *pd_uinfo)
+{
+	crypto4xx_unmap(dev, pd_uinfo->src_va, pd_uinfo->src_nents,
+			pd_uinfo->dst_dma, pd_uinfo->dst_len);
+}
+
 static void crypto4xx_ret_sg_desc(struct crypto4xx_device *dev,
 				  struct pd_uinfo *pd_uinfo)
 {
@@ -501,18 +518,14 @@ static void crypto4xx_cipher_done(struct crypto4xx_device *dev,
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
@@ -541,14 +554,12 @@ static void crypto4xx_aead_done(struct crypto4xx_device *dev,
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
@@ -655,7 +666,9 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
 	unsigned int nbytes = datalen;
 	size_t offset_to_sr_ptr;
 	u32 gd_idx = 0;
-	int tmp;
+	dma_addr_t dst_dma = 0;
+	u32 dst_len = 0;
+	int src_nents, nmapped, i, rc;
 	bool is_busy, force_sd;
 
 	/*
@@ -674,15 +687,16 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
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
@@ -702,6 +716,27 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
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
@@ -729,25 +764,23 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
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
@@ -756,8 +789,7 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
 			dev->gdr_head = fst_gd;
 		if (num_sd)
 			dev->sdr_head = fst_sd;
-		spin_unlock_irqrestore(&dev->core_dev->lock, flags);
-		return -EAGAIN;
+		goto err_unlock;
 	}
 	spin_unlock_irqrestore(&dev->core_dev->lock, flags);
 
@@ -774,6 +806,10 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
 	pd_uinfo->num_gd = num_gd;
 	pd_uinfo->num_sd = num_sd;
 	pd_uinfo->dest_va = dst;
+	pd_uinfo->src_va = src;
+	pd_uinfo->src_nents = src_nents;
+	pd_uinfo->dst_dma = dst_dma;
+	pd_uinfo->dst_len = dst_len;
 	pd_uinfo->async_req = req;
 
 	if (iv_len)
@@ -800,28 +836,22 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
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
@@ -838,10 +868,7 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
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
@@ -898,6 +925,11 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
 	writel(0, dev->ce_base + CRYPTO4XX_INT_DESCR_RD);
 	writel(1, dev->ce_base + CRYPTO4XX_INT_DESCR_RD);
 	return is_busy ? -EBUSY : -EINPROGRESS;
+
+err_unlock:
+	spin_unlock_irqrestore(&dev->core_dev->lock, flags);
+	crypto4xx_unmap(dev, src, src_nents, dst_dma, dst_len);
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

