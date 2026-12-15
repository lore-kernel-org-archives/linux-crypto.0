Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797296525;
	b=UZzlExeKJbZrVrdl6YAUpa9cgBjAj6b+PHOgxN8Bxxf3B2Xmnep/0OxY9Y/w4Jae3TW4
	 wpMT6FDKeNTjjxW2dZ+Itn5f/QkcDVrUQf5d1uCA59SsJn28B6dhtmvrlJlBEcN557Hpm
	 /Xvf9+BQ6cC/qzXoKdRBRJjNuUHBkQIy/wbFVlotQvytbMGZ1fqCKyiLKW+qrnLl00IqW
	 Hmq0W9hVl6LxUYqEPHCDt9MFSMZAU190oV9p4pSs5vWkzSrg5gT0z+yy3GOfB8AoItMwj
	 7AAOF+AIRgL8oWObCVP5XEyP5le7DOWC46eLDCCIkR0KMCtZhqZsg2KM+saRu6Dn9hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296525;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2zXUF8dyGYVntDQvV3gwOyJtPcxoiMr8B4HIkVsDAxc=;
	b=Sg6+EthmZbPGnWpvoJL5u9CXUxAwzLx5u76ym1WjB5IrY1yCiicrekXOThaq1mSA2ho8
	 T59n5PtwkUEo3WXBbDAwRu2eTzDpG0MrFRc2H84EJ0nBE/tG4rFKNJvfgfgduHJA5s/VG
	 qTizIYbIJUpzboKQgcgC03xZ7Vxo0g30AoZdyQYcHD9sSbmRg6wWY4J8oBRoXRe1Ti6Au
	 BjSLMhQH3mAWCLynrpwsvbL9OoTLTqxwLVpo3XzFqLetiWmik6gZvXdyFso949qasv14S
	 ENe1UzXFzYUW5E2tmOUTsfInPTxNQxchwm+bBsn1s1LxMWBv/HUWZeTcI/Xr9UlvBGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OlLvb8rO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h0KqL9zC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE87606A321
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 01:02:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FE87606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OlLvb8rO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h0KqL9zC
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6PCG699133
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 01:02:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2zXUF8dyGYVntDQvV3gwOyJtPcxoiMr8B4HIkVsDAxc=; b=OlLvb8rON1Q/d/5x
	TrrUdoRQMsl17wi7rQ2EOJZtkpOHOK+3RgUvJFRofRjFAjDdg6WfFri5pIVHCyzJ
	yU0PI0nm18i6zA4aQre4PZryRqv1P624mnnCdfIbxILtIpn+Qob53kM61WFDl/Wr
	MucfgiiY+UdG5NdQKcyG0NGiBbIpwbJhxquXUuUDLPJAbFnF4JBI0MH9csTtUwQT
	PfWBzcKD16XWtaFz0e7MVbCwIr5wqzaG7LC2CII9sSR1MZy1AAUy1q8dM0XJK/D4
	TjpLLMLWCeiKF2RC/O6pmnh6ue6mwGd4rZhdvX1DCkLHz6+AGdHanSTJCkF5eRWb
	SOMtrQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd9bkx8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 01:02:03 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0a705db8dso161246b3a.3
        for <linux-crypto@vger.kernel.org>; Mon, 14 Dec 2026 17:02:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797296523; x=1797901323; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2zXUF8dyGYVntDQvV3gwOyJtPcxoiMr8B4HIkVsDAxc=;
        b=h0KqL9zCUimhrgdlsrCT4EqqUEOHTeaMWxAM1yWZqIz/6yi+wjmoYxv9c0ttc9oRMk
         FLNNya1NZvJKs3k+upnKiVFKTiazrpTt62MsynVdfO9SdVp1OfiI9D8by9TVUtxuGOHS
         M49hagAhKVOm63WdTbdB5s3Znq6ZMnyXrUImrHfUtUL7hNX23BlSCZ9DjO31iNxn0/sX
         T4Bk4Zh8nbvFvYROZF4j1umRSEY4oncsQSMPWaMhtdgcvYNs5SDS5Y0mrp9ZRX+bDUeW
         4d/ksmpN03KBFDz202f0+TxYU7AoGcjN0FmdUHsXB2nB5uCgCrcCqA8nO6uFUT4HKGoh
         BtNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797296523; x=1797901323;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2zXUF8dyGYVntDQvV3gwOyJtPcxoiMr8B4HIkVsDAxc=;
        b=L7ea7/AsDc/hw4vq8dEVbao3/P1FV6+IYSZWi7YE/nXBd//gMsVz8HOugSAs7+VvpR
         qENkKFfyBD09JuWTlmufTQh8sytMIrttuHCkOTD4t8t7oLN9k42cA4A78uCiNv1adUaq
         doOnvnny3WeZBZnJMZuO4CchZQWdUCi5C3PdH/7iUdAPGWQoEqGJdSeibwz9k5NbWlQI
         u0HA8Rrd3tIx9rT3RQkc2u8eamGp7zR+Yp/9rg7jCWjFSicNVtcf20Lc3wVqYTa9J4Xw
         ksgVwT6d9LqlUd/RjPu9w24dB78N3iupkSTs15NaLkyKu0jhZ0XDm5lEqPisXl8Ll0hS
         JVzQ==
X-Forwarded-Encrypted: i=1; AL+hErH5MEc8QNPZ2/v1WUOBFgbTpD4AMfsnR0qmX/vA4YT0JmaNAlQdxK35tLUPTC0DFGVFmQDsUegffDrKfm8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEDjTx39qOY9c3X2/Eb+CeI+bkca5W5iqWqQylVFiH2JL52fYw
	LMc7ycvQYPy/onGZ3p5xsdok4BiN3pEbPmnw/p1xpsGPAlriO3T+6T7o8W44gk7GuWoOfJif7bU
	Ma4P8kQJ69IR5jlNJrS5k/v938vJdr//iwsHA2FySIYeyjCrQ51Aef9kbffzFcbUVuNI=
X-Gm-Gg: AZFdTZc+RVYTEaRzeKKaNg/HAdvuuqqE0VOEapKSFQatI2oWenDfuTR2K6KIvhPqAXf
	+htmVMCkGuh0BxhGPsRmz28ZIHfn0HpnkhKxtmNrSMjf9UQIV5Rfbhp9MFjLZMBOmUhOIJUSbNE
	1jGsYPhm1NhVX99BlYyVgaUWsTBRxqyxm0Yn9cu+qA2JKi17usTMDiyLDDvy+05Lj/ytzrr3s5t
	HKMMORlKSHFgVYtFAEHARovefrVeN9fMSihzf7fJZ3ieDLDZSkUDcfc4As0XrCwwTSK9BQ3rmJs
	ZCOCPpah9uEVjHFBoyRjXsVKrrj2hhlaX6B7syjFkw1L9URQsH/9EJ1PjuN1thywwl8aL8SJtgg
	PAuunmIB1/ffvOzrjHxa4L5E9/3tHYJkGjNNFAkaLGqm+4phdNRdBBaErMhA/3atmyd4X/eGP8D
	EhC0RYuR912/xn7NM3BmV0SR18xVdZz/ZBVaZ++fnHDU4jOIA1Gg==
X-Received: by 2002:a05:6a00:414c:b0:8e0:e493:ca26 with SMTP id d2e1a72fcca58-8ef4b4ce2dcmr357379b3a.4.1797296523171;
        Mon, 14 Dec 2026 17:02:03 -0800 (PST)
X-Received: by 2002:a05:6a00:414c:b0:8e0:e493:ca26 with SMTP id d2e1a72fcca58-8ef4b4ce2dcmr357347b3a.4.1797296522637;
        Mon, 14 Dec 2026 17:02:02 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c94sm89409b3a.15.2026.12.14.17.01.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 17:02:02 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:01:21 +0800
Subject: [PATCH v3 5/9] crypto: qce: Derive input prefixes from shared DMA
 mappings
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-5-fba1486dbf2c@oss.qualcomm.com>
References: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com>
In-Reply-To: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>,
        Stanimir Varbanov <svarbanov@mm-sol.com>,
        Thara Gopinath <thara.gopinath@linaro.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org,
        Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797296499; l=4070;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=H0tksvk+A8zr/wbNRDIH6qjgimcXLLhJhMooc/UYZN8=;
 b=KQuBa/UegHlAXG7Tckx24n5oOLm8rTZTPBA3+V4+KnlTyKzbMXqlkqNPaYXkjfpdFOsCn+I+/
 hLS1W31Ejb/BM0sXRIXGnOLrpMSO4+LSEg4Yep4fwj61m49K531ELQ2
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b20918b cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=-BqejXJ30Jeggn1wtiYA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: QVc1kCKndhWx5jae4_LHLlaTQ7H-nTzJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAwMyBTYWx0ZWRfX+7Y/iDNmkRwa
 XEBJC1d2DC39mU3PHEBDWfS9bod0AOqyEGShDvATWp8OYduC1cOv5F+eddVHUR8GPnaEWCYhFma
 tVzlCPDIdwaF07b9GZacWmajbbfWdG9WNEKEvSYbwPKdhGSR+fJlre2JkLfMyzD/HLTrkulhiR3
 p9TQKMBf8huDgIcZQDsGoNGTq9yVfLeD4sNq/mmqxK1ri97jN8D6Pfy+Ph1Q8O04GMlpmjgkFaZ
 JAGHNeHlfqWMAPw3OD+0a7Xk2VZmFm+KmH9+C23pl5Oor2tr3Cf6WArq91JwuduRAvIiVrljmJR
 7YmVVyDuq6xjENacFEYG8wwr43DUINgxNICwXW465CtT0nQIPjXNOtTiG8wb5r9iIjXhMoDwuSe
 8v0VlavsEl7aMGur97zhITD2ytLUF80HZ6QXs1PhzEgHdDGp3d5Vf6mJlcZnVZvSOOnJyUXleug
 hQm+E4ZOVG2kv/GWIUg==
X-Proofpoint-ORIG-GUID: QVc1kCKndhWx5jae4_LHLlaTQ7H-nTzJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAwMyBTYWx0ZWRfX6CrK7IYCG/Pm
 R+NcYV/F9OJzn8ghdKG2dMiBtELKPuoEpsJV3pCDfUQefal0x/e8pMzHkf9Ln7eJfgc4VqFDYWc
 GEEdqhZIGgK9XL0iby7BFzmBu5NXoKs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150003

In-place requests map a destination table containing both the payload
and output-only result bytes. The input DMA must cover only the prefix
consumed by the engine. Subtracting one mapped entry is insufficient:
dma_map_sg() can merge the payload and result into the same DMA segment,
and a legal input boundary need not be a scatterlist entry boundary.

Borrow the original mapped list when the input ends at a DMA segment
boundary. Otherwise allocate a chained table sized to the mapped prefix,
copy only DMA addresses and lengths, and truncate the final segment.
Keep mapping ownership on the parent table and free only the owned view.
This avoids flat allocations sized to the unmerged physical list.

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

---
Changes in v3:
- Borrow exact-boundary prefixes; use chained DMA-only views for
  truncated segments.
---
 drivers/crypto/qce/dma.c | 60 ++++++++++++++++++++++++++++++++++++++++++++++++
 drivers/crypto/qce/dma.h |  3 +++
 2 files changed, 63 insertions(+)

diff --git a/drivers/crypto/qce/dma.c b/drivers/crypto/qce/dma.c
index 866e84a4ca5823142ffc0187b4b3eb7a415a80a1..3f6469bdca976f2b4467cac44fe21d059380559e 100644
--- a/drivers/crypto/qce/dma.c
+++ b/drivers/crypto/qce/dma.c
@@ -147,6 +147,66 @@ int qce_dma_prep_sgs(struct qce_dma_data *dma, struct scatterlist *rx_sg,
 	return ret;
 }
 
+/**
+ * qce_dma_sg_prefix() - obtain a byte-bounded view of an active DMA mapping
+ * @sgl: parent scatterlist with its DMA mapping still active
+ * @mapped_nents: parent DMA segment count
+ * @len: input byte count excluding output-only tail bytes
+ * @prefix: borrowed parent list or owned view stored in @table
+ * @table: initially empty table owning any allocated view
+ * @gfp: allocation flags for the calling request
+ *
+ * A segment-aligned prefix borrows the parent list without allocation.
+ * Otherwise allocate a chained table of DMA entries and truncate its tail.
+ * The caller must only unmap the parent list and free @table after use.
+ *
+ * Return: DMA entry count for the prefix or a negative error code.
+ */
+int qce_dma_sg_prefix(struct scatterlist *sgl, int mapped_nents,
+		      unsigned int len, struct scatterlist **prefix,
+		      struct sg_table *table, gfp_t gfp)
+{
+	struct scatterlist *sg, *view;
+	unsigned int remaining = len;
+	int i, nents = 0, ret;
+
+	if (!len || mapped_nents <= 0 || table->sgl)
+		return -EINVAL;
+
+	for_each_sg(sgl, sg, mapped_nents, i) {
+		if (!sg_dma_len(sg))
+			return -EINVAL;
+		if (remaining > sg_dma_len(sg)) {
+			remaining -= sg_dma_len(sg);
+			continue;
+		}
+		nents = i + 1;
+		if (remaining == sg_dma_len(sg)) {
+			*prefix = sgl;
+			return nents;
+		}
+		break;
+	}
+	if (!nents)
+		return -EINVAL;
+
+	ret = sg_alloc_table(table, nents, gfp);
+	if (ret)
+		return ret;
+
+	view = table->sgl;
+	remaining = len;
+	for_each_sg(sgl, sg, nents, i) {
+		sg_dma_address(view) = sg_dma_address(sg);
+		sg_dma_len(view) = min(remaining, sg_dma_len(sg));
+		remaining -= sg_dma_len(view);
+		view = sg_next(view);
+	}
+	*prefix = table->sgl;
+
+	return nents;
+}
+
 int qce_dma_initialize(struct qce_dma_data *dma)
 {
 	struct bam_fifo_config fifo = {
diff --git a/drivers/crypto/qce/dma.h b/drivers/crypto/qce/dma.h
index e488c68a4cf7b9b1120dc29828e0eaa5934b2a89..4592977cbab81f382997340aafeb11662f87a583 100644
--- a/drivers/crypto/qce/dma.h
+++ b/drivers/crypto/qce/dma.h
@@ -42,6 +42,9 @@ int qce_dma_prep_sgs(struct qce_dma_data *dma, struct scatterlist *sg_in,
 int qce_dma_initialize(struct qce_dma_data *dma);
 void qce_dma_issue_pending(struct qce_dma_data *dma);
 int qce_dma_terminate_all(struct qce_dma_data *dma);
+int qce_dma_sg_prefix(struct scatterlist *sgl, int mapped_nents,
+		      unsigned int len, struct scatterlist **prefix,
+		      struct sg_table *table, gfp_t gfp);
 struct scatterlist *
 qce_sgtable_add(struct sg_table *sgt, struct scatterlist *sg_add,
 		unsigned int max_len);

-- 
2.43.0

