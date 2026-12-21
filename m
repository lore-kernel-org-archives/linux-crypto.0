Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854837;
	b=xACVDSyXU660D0U8WOknscFCDDfwprPSt/LrgIiHqYrNaRuhK2PmHevUZ9Tbip0Xg9qc
	 ysXkVfG740ct7dcpl6SuxxLka+RgHZNAJUoWojC2iMDc6QlTKSTTL3zt6fPPMMEJQ04mh
	 AIOZZWXd3bxvXqUtxyGuyiVeKXUkHa7IsrELcjDGo/d+fvAJt7pH80n+RMUcIwwvPsr0m
	 zlKh70GrOwK7mbkJXuhIPOyA3iXJ0L6reO94gyosYDHWtD49rmSBS8wty4KoeG2XcZZAO
	 zvGeuTxlqRG43FpiyyYNNAQVMs5uoyB2IFMghldBI9Q3eDVLgV3JRhaKVXUFpzR/WrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854837;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ynb4SW8WhTDc94Ni+5QRHYOyHtZObMyznZ5x0ZZYoaE=;
	b=QQEYP34RKQB0DxhsfZ53lVUqjptUqcbYJGNqlzIBFCi0ePeeaWDLUu73UL6eatHjKKXE
	 9/OsKCU+S2frkzGoZ3eIoFxprCA3nkgM+/7u+KRg98Fl9B0vYdzDirzXH0uBPasAcPqlh
	 HUPXkhKCX24Y5KDLkJysiB9o36VIMDYQbH5Dk10xHBznLQJ3343ZA8W1NMErYQ1u774Qu
	 Eics/oM/ygo69ddq8bHs4VFuU86R72eqlnP/tO1hvhi+4kPTSAyfKdC/hhXSOtVx9yigV
	 dXcY6wQk4iVg9tvyyQzvOdEdpZkVwSpfGtzob9wtLYz/uS52prn4OI3MS4hUp8ANuCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KAdkxO4p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XaoPzZ+z;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F96606A332
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 12:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3F96606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KAdkxO4p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XaoPzZ+z
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUo552924196
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 12:07:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ynb4SW8WhTDc94Ni+5QRHYOyHtZObMyznZ5x0ZZYoaE=; b=KAdkxO4pXHGvk1a3
	KvB6axpdv8x/4F0B887SlRXou24P5UZrWMumhJsM41UEDpujcE8lf2+3seMc2ETF
	doND/We6qAMP+y4q8sWZebX/zXlL3g54pEfDHnNn7wAdnlgg7IemVosTB5h4+1eC
	znU4Xf6okPoMdupXKhCK73hA/0oZ+lL8KJYHZZIpmRBNKa1dlo6pAzjgROwuTZWE
	s992mBvPQoiTXjMBKRufIstAGgB89V2q1eas21mpV7NTmcXnuV5c5ytp/HoyBcMp
	uwv88KzuTn7pzsZBZmxXiJmpnGQBGTpB5z+F4lWry+6TJrIT5XjjHYIfzWLioAwd
	IrBOyA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3js3jk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 12:07:16 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f55dc6138cso595605ad.0
        for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 04:07:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797854836; x=1798459636; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ynb4SW8WhTDc94Ni+5QRHYOyHtZObMyznZ5x0ZZYoaE=;
        b=XaoPzZ+zNhlRkgqe+r6FI+a7Drm3+Uky9HucOA4z+0hUSfqemvb+ZG3Llx+tGQYUAM
         qVnrB+inFOQB1S+dOzebt5W0LzH3/R+PXU0n4DsCeGGwm3Y5aE9XaL6JmCDy1yXkBm4W
         odckjRrx8O95PlEvxmqOozRO6Ow55Jhq1MbE2y59DxaaK9U9AQF8Y6kpo/BuPVSC4jEW
         wM75P5Y7mL7UBNcNepTauLxW7H7ODxL0PUMxsjIFkbuxcryyJX83ueSiHvLqMWta15BI
         XAO7bWvVoTtLxjuQVI7XMCCJFU7Kjd/zPAvfXYe0BQyTOXPGOo2x3Ypi3+0jazhb3pU5
         UxpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854836; x=1798459636;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ynb4SW8WhTDc94Ni+5QRHYOyHtZObMyznZ5x0ZZYoaE=;
        b=o+kdF4MXWEJP7Q4H8FeHvW9Vcrxbkajwg+t9HZeU7LQ2NcLMBDaecyziHrVXdthgXI
         uC0Kr4riulIdnqglrrtP1qv5W3AOlEZNLJanpRR3K5sj1IpvoOvXZpan3JCgk8icj+a2
         /tkp5qroHP3bZPXqWXUE5S7US2rO6Pgxg/NpOu9MtY7qdiflS48ObGVCBNImjaHY9J/G
         24Zjlpy56x0MGfSwL6uWwM0TMvPvAqE9KVOtcLdLsbR1w6L0oKKwr9cZ2bqn3d8gXsNP
         TI8cPKDEK7mwsbIgbjN1dlYlhkaI+TavzwY6p67BPT4fddUqTYKQxJIG+QsQLFrVksih
         DCnQ==
X-Forwarded-Encrypted: i=1; AL+hErF7v9GCCeY4GypniKKjWTmdNVAlvpFTCePYcpm3EvvockNdmuaTdsvZ6jpr/7LuRpjqtiA373iBaDEKfLU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoFqHyrYA3PFKo5rDoyGTPRf1uuplwLe/yFeca3uIx6lHx0Xtx
	jAAMVa0xRu/jJWyoW2dLn3aWjEF72xoWhRm6f8aXURQCnZ2zs/1prIM2YNevbnn+gcPjrR+bU8w
	r5qoy9NEAGqmKAg8uZ0Q/DGbXy1k7zUrg9O/9m03lLwkDHJMLs1OH+p2eEb7RNtJ6ccLXXoP7F8
	KxIXCJ
X-Gm-Gg: AZFdTZf8/swhah2zns2OEh6RD3drOXs/ieZOTgEW/59d3N0JJKIIEkQ4uDsNi/35czE
	heg1FP1rUT4PVpizC8yQQr8isYaDXYr0DiNxbpz3iTmiQY+NyXMKQN/TfaDfn4zVLQGTKY3vJzX
	0dYf1V1zR1PlBCyowdwPkh9dDc7nzWk7yBWfvNNILwwS+aCL9G7AxGiEntAl3HHpk/uEAQCtxr/
	Y9qrjcOVygvG2Oq06P7VVua4YKTvX3pQ9PYS7Ox6KK38kgPKVFV1pYXhbQp2zO+mFCR13txT1cD
	iziXRM86wb78Cb/Xjdw1g1k8DEnpA8O9G4ELTgTa6HeHniE3DYmLSxFBYA9+19B9mmpJN2f2HLj
	K1JfjpzQqLEBrAOp9NMWPfqMZcAGgK6jJDL33StHVwbo98OCup1bWAChVOfN1QA81p1YJ16qAiT
	pkKRWhOHxtNVzTSqGySjt4Pw3xW3LD5IWcjdRtvq/bRcNaK79RuMN4oMRH
X-Received: by 2002:a17:903:3d05:b0:2f1:7ba9:17f5 with SMTP id d9443c01a7336-2f58cfd7f9fmr41677185ad.40.1797854835663;
        Mon, 21 Dec 2026 04:07:15 -0800 (PST)
X-Received: by 2002:a17:903:3d05:b0:2f1:7ba9:17f5 with SMTP id d9443c01a7336-2f58cfd7f9fmr41676975ad.40.1797854835171;
        Mon, 21 Dec 2026 04:07:15 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52a056sm44711935ad.69.2026.12.21.04.07.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:07:14 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 20:06:31 +0800
Subject: [PATCH v4 6/9] crypto: qce: Isolate the CCM DMA result buffer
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
Message-Id: <20261221-codex-qce-dma-bounds-upstream-20261201-v4-6-86b03b18ed33@oss.qualcomm.com>
References: <20261221-codex-qce-dma-bounds-upstream-20261201-v4-0-86b03b18ed33@oss.qualcomm.com>
In-Reply-To: <20261221-codex-qce-dma-bounds-upstream-20261201-v4-0-86b03b18ed33@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Frank Li <Frank.li@oss.nxp.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Thara Gopinath <thara.gopinath@linaro.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org,
        Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797854806; l=2132;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=xVJIrGgG2wu+5d23Wjg6serU918qUVQ+IPSTUyxnMCY=;
 b=4AeRBlvfsYUOkSr3UoJJ5Fw/Spc08fgNksHtMZs+ahDKEW7k8nTc7h+AHQGexu7nl4te9jdni
 fb+aF42I6fYDYmmBHvMejU6ajJ7iQrSBleMyHAGNw1tlYmf47Hcjbl8
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-GUID: OEy5hiImWyRBOSBDxDG0RMJURCdD9QXL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfXwGBdo12nXTRH
 3JFFXxvr3Bp7YlLqMYJ/PKY/br4n4xgJIPghoxxCw4NukzRGfnhxuZCaIMkh6Bzrqi9a79WXX1N
 DJdcVHi3l3vy1JCnRNbTlbl/ct+2eNg=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b291674 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=sQ2qbsQCnxAAp2Oy2Q8A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: OEy5hiImWyRBOSBDxDG0RMJURCdD9QXL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX4xl03i5jly58
 FSE5W3KIVSdPEYqzaLIMeVVBQ4tW6fJOIw3DsduowFqIprrL92csj89cnq5q337OGdD6RWFPDkG
 e68Y0hWxpFAYXJRCwo2f9pBPQztjuB9hT5en7aOyiREyHybfahtNICoFfrCRHlDYrRXBXfqwgJ9
 lLCVpOw5C38m3vhzVxuzsRHHNxHBLR1xS/fLaNPGVQW3DlWS2Qxr4c4JMzuNt4ZraKIa1Sn6kJP
 vRKNnGUhGzkGomDKLiRtPrFxhC+LkW3ZqHfxljcOMkoPUNVfmgA8SToFq54qx1kLyZOYkyMeJSC
 d3e1OdjN2UCZ3RwRcGxjO+1/UpETMddLGWoHiVNU9i1ujD9jpGh6LCd/3nOVT9gtwm9Ryrhs8j7
 1n5ELHGEHK4XO+J6sfYgseR9nIzsJLuE7BgKxqC67AAsNpgQJFR1IYiAi50laPxWYcMZz/j/Ggn
 s3YqSKH1awxsikjoVCQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210030

The CCM result buffer is embedded in the request context without
cache-line isolation. CPU writes to adjacent fields while the device
owns the buffer can dirty a shared boundary line. DMA unmapping on a
non-coherent system can then overwrite the device-written tag with
stale CPU bytes.

Align the buffer to CRYPTO_DMA_ALIGN and pad its storage so adjacent
fields cannot share its cache lines. This only changes the storage
layout, not the DMA lengths. A later patch adjusts the CCM decrypt
result length.

The preceding bounded-input candidate produced corrupted leading tag
bytes on QCS9100. Cache-line isolation resolved that failure in clean
QCS9100 and Kaanapali full-selftest runs. Place the isolation before the
AEAD change that writes input-view metadata after mapping the result.

Fixes: 9363efb4181c ("crypto: qce - Add support for AEAD algorithms")
Link: https://lore.kernel.org/all/sashiko-outbox-259611@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-259665@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-269747@kernel.org/

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

---
Changes in v4:
- Describe unchanged DMA lengths at this point in the series.
- Add Fixes for the original unisolated CCM DMA storage.
Changes in v3:
- New patch: isolate the CCM DMA result before AEAD metadata updates.
---
 drivers/crypto/qce/aead.h | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/crypto/qce/aead.h b/drivers/crypto/qce/aead.h
index efb8477cc088712fe73bf7e700c206b6b9bee8ae..5e923db889b2f8bf625285b4c29af1bdd1724738 100644
--- a/drivers/crypto/qce/aead.h
+++ b/drivers/crypto/qce/aead.h
@@ -39,7 +39,9 @@ struct qce_aead_reqctx {
 	unsigned int assoclen;
 	unsigned char *adata;
 	u8 ccm_nonce[QCE_MAX_NONCE];
-	u8 ccmresult_buf[QCE_BAM_BURST_SIZE];
+	/* Keep CPU-written fields out of the CCM result cache lines. */
+	u8 ccmresult_buf[ALIGN(QCE_BAM_BURST_SIZE, CRYPTO_DMA_ALIGN)]
+		__aligned(CRYPTO_DMA_ALIGN);
 	u8 ccm_rfc4309_iv[QCE_MAX_IV_SIZE];
 	struct aead_request fallback_req;
 };

-- 
2.43.0

