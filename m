Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797296515;
	b=CPdhUqFn1tvYa7yFxYRpQ2ic6dLDEcEAM+pwBdIEifZRzV3OlyXuR3bR6Eh8g4zICrXD
	 uCj7gfrnOuHyZ/xWW463xQ4s1a5/FzHLGW7wWc2kVH3eZAtJitjSS+yAWVwX+BjoE8IdZ
	 uKUij2bNd5owwcdzGUcXCC3CEfuX/eO25+avJR2a0c5NHU1KEJIGjeaqcp4U0cNfOmo8f
	 +ffEqOMFurIRGCqr/2FkWE7XinYaV5AyyTmLEGDGHYj/bOLGC8wzvQIuEOYWfYxztyXiN
	 Ro6eyg3Tccb8/bMfetJOnKmwNLwmi855md2K6oPfpw2ej9XdTW1v4W4ZQTqClVo/gjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296515;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tB8tEMOZA9k835wcTwWZly0RyjwJTSQD+Gcvo/a6H2w=;
	b=1sT8e4IBLevMNbEVUmXwmFxni3WUUUcpBXWBHmMQAXgZgyKIR7LdYJ0Nr4wwG4IOeHeY
	 SgEP4AbVW+VeNnI3lY9llOECAuruC1HS8TMBEehkpo/Zfm4gd4vIfhRIb68qMVohI43KL
	 Ku431rU9T1SjzWajBFVilVGWMwRS4QAFPzkFIgF+Aq8GP2/0An/3dYAR+q/p1XrzG5SOI
	 mZdb1/Z9Lso3DYoedI8PIQ1fMtEz4NEGrPM2g3odwg7Q1wcujLGwbX3Mh3smQIkiFnuzE
	 sny4o7TJRj69mz8shWlBllQ//3/8otg8WoRxI9Zf9YIIiAJL0hb0NrwqlTbs5jUpveA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C3TS97tL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cQzioPl0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9747D606A324
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 01:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9747D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C3TS97tL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cQzioPl0
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF0F9Yc327629
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 01:01:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tB8tEMOZA9k835wcTwWZly0RyjwJTSQD+Gcvo/a6H2w=; b=C3TS97tLXB54EeSo
	Hu3jdXaLUPxgPcc58Rv8t7L2EW/Agwp1D8Hkm6qTNkCNflrnKkGXkAA+nk0eAbln
	SJln84jTE3zcfLigAY1hYicrr7yAPCQRQf+ZGMcx+yN/Cy9mL2ZQjcsUwLLCx/t2
	5PzzYl7c7sDn+rwhwluzL5svhJxpXgu209sk+efkQvfUHqPZKEVS7QQYyWAK1+So
	5sGZAfHbMF9jxrlJFIujgkMJFaHgEWePwJPrxGqYiq0XECnFTelJiZa32aRVYWva
	z6Hg+xk5ACvaCJtJutXVH25SKCDi1m2fr5RKZdVclDTblMzFxMLMvgO9YKKQCZGO
	RPGHLg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhr42h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 01:01:53 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b890462b83so163231a91.3
        for <linux-crypto@vger.kernel.org>; Mon, 14 Dec 2026 17:01:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797296512; x=1797901312; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tB8tEMOZA9k835wcTwWZly0RyjwJTSQD+Gcvo/a6H2w=;
        b=cQzioPl0SLp8zXgV6cu6r/d6uPmbW+XaLAZpMim5d7dvx4MyYnQrs78e9olix5mbf/
         0x19CZkrEcjvjARVWuuDlJtb2MtUGXH+i0y5LdJUfIBtGx9zMAhknBndc6ZefUTS1nrp
         HTSYfCNNYEdk6Dae2R3qJyOjNXLbdErT/EfAHWfgDwv8e/eXf28LCiGx5jfwXLFFy3qR
         pKnkgKx2gTrnUq1YM11r1tqtMiYpDpO4DHhQyLJ0iRgtUM1+cUf1dxkN5soVNjIaXrfE
         Cj3c7WQrh2Aak3/mgc4NE6SiFMyKIfnqzV0arGjRGRFv89Gaur84WMhmEElYXrQrWFPS
         xDeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797296512; x=1797901312;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tB8tEMOZA9k835wcTwWZly0RyjwJTSQD+Gcvo/a6H2w=;
        b=RoE+qRbyrxN78fD1HxHiQOjsiRKE9GvseqwOmWoi1NPMCeq62xipoJTn2q2yLnLyxU
         RKSAzsNpJ6pMiS+cdiQQy85zq3967hetQAlUCEtxMrtBES5axP0OFTtRxqnJ5c6fIFLp
         QYcNL8+SE5RXuD321gOx6mL2VcqUX0Ut2WwxyqW0ePqZM5gb5ZD8z3h0RfqW9N4uE1iM
         bv4SGde7Mmxz61Yz8hv4oN0vfpG5GuKau2PliwUdQUFArU7ADYNncDqjg2ew6HkJFZHv
         yfPxeEtOoQRvrC1kJ1Nyaa8UaGQ21VotP6uIkJYa8HwjFyBXAAkdtCu+uk7lDr89X0xY
         +dgQ==
X-Forwarded-Encrypted: i=1; AL+hErHBW6ec7ynZ9VHFsioea3qIpn1rMiGgJgsiphupac+iiSS3MWuNdK4Um79qdYrF61ZIMLkBkzATSMZaeFw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvpCvf89A6BQ3JmfpKcyLyp4UP9aWYERcP6MTrmTnV6090R4ig
	YO7tlXr546GiSMbmUDW6bXk9CicNFcmZxSVyQmls++9Zy2p+zYVAfFeFQH0X0wkV+38HL8w+L5l
	lEQE8MAb98lVjkq53UiTtrytv24G0KElCfQUMuhm3RiAZWVtVniFPhDlutSanEkBRP4Ve4T/9ks
	A=
X-Gm-Gg: AZFdTZf2QdilC7TfUgSN//HAaoDFSc4kAe2Dvn8fsmu7C+504P8i4HtWnJsauVmxWa/
	JE4cNNrySrliAPA4GrqS/Mv+3gZxBNamE0eO3CnEl21lvbIwkHUJ/KZENd9G6p9uZlPonImQjXK
	z2mxkc8LBhb4zH6kT3p6vLJf/S03Vz2191aZp3huL87Ri8HDylLWj92Qaswj+aoAY13JJQsxgEX
	Uaf6Uu0diWpvOzFf05aG+dafLJs5pHYYshhXFTO9/MYiyR8lVhz04i9123b2VsBnYCAfXNhpQjk
	Z7pm8g2p/CpirpC0YpI2ptmnnSnXDGnx2EmP56bhUotCtOPD4DgC01UfaDFMSSHsAepEcZCDwnC
	clwsuUYLWdUIGT8h+IiaEAfFY2LX9mhVq9gLllNngdBLhd8Z+9FZuKzrTedzByMxitNZUDKvrTm
	1FwuU+ForPpukldA23Sk0jD3WmrinPk+ALRreysGTdqLTa/DX23A==
X-Received: by 2002:a17:90b:5870:b0:3b1:2810:dfd6 with SMTP id 98e67ed59e1d1-3b8ea030760mr6489583a91.64.1797296512077;
        Mon, 14 Dec 2026 17:01:52 -0800 (PST)
X-Received: by 2002:a17:90b:5870:b0:3b1:2810:dfd6 with SMTP id 98e67ed59e1d1-3b8ea030760mr6489555a91.64.1797296511540;
        Mon, 14 Dec 2026 17:01:51 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c94sm89409b3a.15.2026.12.14.17.01.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 17:01:51 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:01:18 +0800
Subject: [PATCH v3 2/9] crypto: qce: Bound hash input DMA to the current
 segment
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
Message-Id: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-2-fba1486dbf2c@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797296498; l=12177;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=vgeYLUD2oXKheqZJrCSQRM7VhW+vOECeDbOJ91u1Uuo=;
 b=Zl4PK51HbxsFhwOqQB6R/ja0Ez1DQKa3q8qr+Hvf5ed7qxczNmFo9yGdu6+iTf6vp6tFs1SJB
 9MRjtyaHrygCjfHNbNGjajghJ53uNI7ozwpE4xEnIWVk/I682mZoCUY
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAwMyBTYWx0ZWRfX02aWYvSgd/XM
 ytetSoG6R7TVaI7q+p68QN7LehA/v+P4P9n3XrZGDSrtoP+1yQNqZaHsvp/rJHHZ979M8sUBfof
 aPD/8DoxKf/VZTTfNP89/5qrx6wUX4WIVQNEU8L3zwCRlYUeXO2Q0VXF4WFHYFFJD2Gd6sFoZXW
 Ao0RzPJIvWRnr0baGMJCzRkJ8NP74S8OWvIQTMf5tSSLeAnGWQIS7swDxvDutABgz+iUMku7Qvw
 zo1WkJIviPGN9zmfevuS2WxKXVoBxx+ZT0WOAZ66zFD/9+g23AymlSayBX4nqGh+zfxTSQbRzdC
 mITkdUw9VX/vZHAVQkjb+Nn2Q1qjH74SzhNJ6yYmMbV2cl5RSei4peTt2GqXo+gYpAXQrnWv7JP
 Jqt6KiL61JDFAmgJ/K++E5R4ReTdGdfccKs2jGxIEGjNO6q6sGKgpCiHaYSTkKpyF/O1gYBRtc1
 EgzSY+wLE2QqXZpjZwA==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b209181 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pZedixjbDHnnpTVY0uIA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: BbUgBRRY3H2n6bQWUeQrvUsLj2wnpinV
X-Proofpoint-GUID: BbUgBRRY3H2n6bQWUeQrvUsLj2wnpinV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAwMyBTYWx0ZWRfX0bdHiYwIa3Xx
 Vf94zP0ZrsMCY9QtqYkC0stQJndLmD9tcMDwojF+4+Kk4b93uKQOubXPJptsmn0jGxgo/277hdg
 2UGTdsxWi/7Pgl1mhir/QAHF66Tlyxo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150003

Hash updates submit complete blocks and retain trailing bytes for a
later submission. Reducing req->nbytes does not shorten the caller's
scatterlist. Counting entries with sg_nents_for_len() and mapping them
in full can send the retained bytes to BAM as well, exceeding the
programmed hash segment and preventing request completion.

Build a source table bounded to the active segment without copying the
payload. Validate the mapped input length, pass the mapped entry count
to descriptor preparation and keep the original count for unmapping.
Free the table on completion and submission failure, and restore the
caller's source list and byte count on failure, including a runtime PM
failure before dispatch and a rejected enqueue.

Advertise CRYPTO_ALG_ALLOCATES_MEMORY because building the table can
allocate on the request path. This lets callers that exclude such
algorithms continue to do so.

Fixes: ec8f5d8f6f76 ("crypto: qce - Qualcomm crypto engine driver")
Link: https://lore.kernel.org/all/sashiko-outbox-242399@kernel.org/

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

---
Changes in v3:
- Restore ahash caller fields on pre-dispatch PM failure and rejected
  enqueue.
---
 drivers/crypto/qce/core.c |  16 +++++++
 drivers/crypto/qce/core.h |   2 +
 drivers/crypto/qce/sha.c  | 117 ++++++++++++++++++++++++++++++++++++----------
 drivers/crypto/qce/sha.h  |   5 +-
 4 files changed, 115 insertions(+), 25 deletions(-)

diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
index cff96487a372cda594105394480a4c9f6ca4a71f..8bf11b306c981d387b08c75864c8337854591cb0 100644
--- a/drivers/crypto/qce/core.c
+++ b/drivers/crypto/qce/core.c
@@ -87,6 +87,21 @@ static int qce_handle_request(struct crypto_async_request *async_req)
 	return -EINVAL;
 }
 
+static void qce_restore_request(struct crypto_async_request *req)
+{
+	u32 type = crypto_tfm_alg_type(req->tfm);
+	const struct qce_algo_ops *ops;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(qce_ops); i++) {
+		ops = qce_ops[i];
+		if (type == ops->type && ops->restore_req) {
+			ops->restore_req(req);
+			return;
+		}
+	}
+}
+
 static int qce_handle_queue(struct qce_device *qce,
 			    struct crypto_async_request *req)
 {
@@ -122,6 +137,7 @@ static int qce_handle_queue(struct qce_device *qce,
 	 */
 	err = pm_runtime_resume_and_get(qce->dev);
 	if (err) {
+		qce_restore_request(async_req);
 		qce->result = err;
 		schedule_work(&qce->done_work);
 		return ret;
diff --git a/drivers/crypto/qce/core.h b/drivers/crypto/qce/core.h
index 6eda6e617b811420c0c3cc53988cb15a23abafe2..4d1d8c929c0137c07b4288f074b9d49afd4a0ca1 100644
--- a/drivers/crypto/qce/core.h
+++ b/drivers/crypto/qce/core.h
@@ -56,12 +56,14 @@ struct qce_device {
  * @register_algs: invoked by core to register the algorithms
  * @unregister_algs: invoked by core to unregister the algorithms
  * @async_req_handle: invoked by core to handle enqueued request
+ * @restore_req: restore caller fields if dispatch fails before the handler
  */
 struct qce_algo_ops {
 	u32 type;
 	int (*register_algs)(struct qce_device *qce);
 	void (*unregister_algs)(struct qce_device *qce);
 	int (*async_req_handle)(struct crypto_async_request *async_req);
+	void (*restore_req)(struct crypto_async_request *async_req);
 };
 
 #endif /* _CORE_H_ */
diff --git a/drivers/crypto/qce/sha.c b/drivers/crypto/qce/sha.c
index 1f929b8d7c5a8c3dc977796b4314ede83318125a..74cb3aa3234da409cc5c2daee2ffbf38b2d084c5 100644
--- a/drivers/crypto/qce/sha.c
+++ b/drivers/crypto/qce/sha.c
@@ -6,6 +6,7 @@
 #include <linux/device.h>
 #include <linux/dma-mapping.h>
 #include <linux/interrupt.h>
+#include <linux/slab.h>
 #include <linux/string.h>
 #include <linux/unaligned.h>
 #include <crypto/internal/hash.h>
@@ -31,6 +32,67 @@ static const u32 std_iv_sha256[SHA256_DIGEST_SIZE / sizeof(u32)] = {
 	SHA256_H4, SHA256_H5, SHA256_H6, SHA256_H7
 };
 
+static void qce_ahash_restore_req(struct crypto_async_request *async_req)
+{
+	struct ahash_request *req = ahash_request_cast(async_req);
+	struct qce_sha_reqctx *rctx = ahash_request_ctx_dma(req);
+
+	req->src = rctx->src_orig;
+	req->nbytes = rctx->nbytes_orig;
+}
+
+static int qce_ahash_enqueue(struct ahash_request *req)
+{
+	struct qce_alg_template *tmpl = to_ahash_tmpl(req->base.tfm);
+	struct qce_device *qce = tmpl->qce;
+	int ret;
+
+	ret = qce->async_req_enqueue(qce, &req->base);
+	if (ret != -EINPROGRESS && ret != -EBUSY)
+		qce_ahash_restore_req(&req->base);
+	return ret;
+}
+
+static int qce_ahash_prepare_src(struct ahash_request *req)
+{
+	struct qce_sha_reqctx *rctx = ahash_request_ctx_dma(req);
+	struct scatterlist *sg;
+	gfp_t gfp;
+	int ret;
+
+	rctx->src_nents = sg_nents_for_len(req->src, req->nbytes);
+	if (rctx->src_nents <= 0)
+		return rctx->src_nents ?: -EINVAL;
+
+	gfp = (req->base.flags & CRYPTO_TFM_REQ_MAY_SLEEP) ?
+		GFP_KERNEL : GFP_ATOMIC;
+	ret = sg_alloc_table(&rctx->src_tbl, rctx->src_nents, gfp);
+	if (ret)
+		return ret;
+
+	/* Exclude bytes buffered for a later hash submission. */
+	sg = qce_sgtable_add(&rctx->src_tbl, req->src, req->nbytes);
+	if (IS_ERR(sg)) {
+		ret = PTR_ERR(sg);
+		sg_free_table(&rctx->src_tbl);
+		return ret;
+	}
+	sg_mark_end(sg);
+	return 0;
+}
+
+static int qce_ahash_check_input(struct ahash_request *req, int mapped_nents)
+{
+	struct qce_sha_reqctx *rctx = ahash_request_ctx_dma(req);
+	struct scatterlist *sg;
+	u64 total = 0;
+	int i;
+
+	for_each_sg(rctx->src_tbl.sgl, sg, mapped_nents, i)
+		total += sg_dma_len(sg);
+	return total == req->nbytes ? 0 : -EINVAL;
+}
+
 static void qce_ahash_done(void *data)
 {
 	struct crypto_async_request *async_req = data;
@@ -48,8 +110,10 @@ static void qce_ahash_done(void *data)
 	if (error)
 		dev_dbg(qce->dev, "ahash dma termination error (%d)\n", error);
 
-	dma_unmap_sg(qce->dma_dev, req->src, rctx->src_nents, DMA_TO_DEVICE);
+	dma_unmap_sg(qce->dma_dev, rctx->src_tbl.sgl, rctx->src_nents,
+		     DMA_TO_DEVICE);
 	dma_unmap_sg(qce->dma_dev, &rctx->result_sg, 1, DMA_FROM_DEVICE);
+	sg_free_table(&rctx->src_tbl);
 
 	memcpy(rctx->digest, result->auth_iv, digestsize);
 	if (req->result && rctx->last_blk)
@@ -78,7 +142,7 @@ static int qce_ahash_async_req_handle(struct crypto_async_request *async_req)
 	struct qce_alg_template *tmpl = to_ahash_tmpl(async_req->tfm);
 	struct qce_device *qce = tmpl->qce;
 	unsigned long flags = rctx->flags;
-	int ret, src_nents;
+	int ret, mapped_nents;
 
 	if (IS_SHA_HMAC(flags)) {
 		rctx->authkey = ctx->authkey;
@@ -88,16 +152,20 @@ static int qce_ahash_async_req_handle(struct crypto_async_request *async_req)
 		rctx->authklen = AES_KEYSIZE_128;
 	}
 
-	rctx->src_nents = sg_nents_for_len(req->src, req->nbytes);
-	if (rctx->src_nents < 0) {
-		dev_err(qce->dev, "Invalid numbers of src SG.\n");
-		return rctx->src_nents;
+	ret = qce_ahash_prepare_src(req);
+	if (ret)
+		goto error_restore_req;
+
+	mapped_nents = dma_map_sg(qce->dma_dev, rctx->src_tbl.sgl,
+				  rctx->src_nents, DMA_TO_DEVICE);
+	if (!mapped_nents) {
+		ret = -EIO;
+		goto error_free_src;
 	}
 
-	src_nents = dma_map_sg(qce->dma_dev, req->src, rctx->src_nents,
-			       DMA_TO_DEVICE);
-	if (!src_nents)
-		return -EIO;
+	ret = qce_ahash_check_input(req, mapped_nents);
+	if (ret)
+		goto error_unmap_src;
 
 	sg_init_one(&rctx->result_sg, qce->dma.result_buf, QCE_RESULT_BUF_SZ);
 
@@ -107,10 +175,10 @@ static int qce_ahash_async_req_handle(struct crypto_async_request *async_req)
 		goto error_unmap_src;
 	}
 
-	ret = qce_dma_prep_sgs(&qce->dma, req->src, src_nents,
+	ret = qce_dma_prep_sgs(&qce->dma, rctx->src_tbl.sgl, mapped_nents,
 			       &rctx->result_sg, 1, qce_ahash_done, async_req);
 	if (ret)
-		goto error_unmap_dst;
+		goto error_terminate;
 
 	qce_dma_issue_pending(&qce->dma);
 
@@ -122,10 +190,15 @@ static int qce_ahash_async_req_handle(struct crypto_async_request *async_req)
 
 error_terminate:
 	qce_dma_terminate_all(&qce->dma);
-error_unmap_dst:
 	dma_unmap_sg(qce->dma_dev, &rctx->result_sg, 1, DMA_FROM_DEVICE);
 error_unmap_src:
-	dma_unmap_sg(qce->dma_dev, req->src, rctx->src_nents, DMA_TO_DEVICE);
+	dma_unmap_sg(qce->dma_dev, rctx->src_tbl.sgl, rctx->src_nents,
+		     DMA_TO_DEVICE);
+error_free_src:
+	sg_free_table(&rctx->src_tbl);
+error_restore_req:
+	req->src = rctx->src_orig;
+	req->nbytes = rctx->nbytes_orig;
 	return ret;
 }
 
@@ -183,8 +256,6 @@ static int qce_ahash_update(struct ahash_request *req)
 {
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
 	struct qce_sha_reqctx *rctx = ahash_request_ctx_dma(req);
-	struct qce_alg_template *tmpl = to_ahash_tmpl(req->base.tfm);
-	struct qce_device *qce = tmpl->qce;
 	unsigned int total;
 	unsigned int hash_later;
 	unsigned int blocksize;
@@ -248,7 +319,7 @@ static int qce_ahash_update(struct ahash_request *req)
 	req->nbytes = total - hash_later;
 	rctx->buflen = hash_later;
 
-	return qce->async_req_enqueue(tmpl->qce, &req->base);
+	return qce_ahash_enqueue(req);
 }
 
 /*
@@ -296,8 +367,6 @@ static int qce_ahash_finalize_zero(struct ahash_request *req)
 static int qce_ahash_final(struct ahash_request *req)
 {
 	struct qce_sha_reqctx *rctx = ahash_request_ctx_dma(req);
-	struct qce_alg_template *tmpl = to_ahash_tmpl(req->base.tfm);
-	struct qce_device *qce = tmpl->qce;
 
 	if (!rctx->buflen)
 		return qce_ahash_finalize_zero(req);
@@ -313,14 +382,12 @@ static int qce_ahash_final(struct ahash_request *req)
 	req->src = rctx->sg;
 	req->nbytes = rctx->buflen;
 
-	return qce->async_req_enqueue(tmpl->qce, &req->base);
+	return qce_ahash_enqueue(req);
 }
 
 static int qce_ahash_digest(struct ahash_request *req)
 {
 	struct qce_sha_reqctx *rctx = ahash_request_ctx_dma(req);
-	struct qce_alg_template *tmpl = to_ahash_tmpl(req->base.tfm);
-	struct qce_device *qce = tmpl->qce;
 	int ret;
 
 	ret = qce_ahash_init(req);
@@ -335,7 +402,7 @@ static int qce_ahash_digest(struct ahash_request *req)
 	if (!rctx->nbytes_orig)
 		return qce_ahash_finalize_zero(req);
 
-	return qce->async_req_enqueue(tmpl->qce, &req->base);
+	return qce_ahash_enqueue(req);
 }
 
 static int qce_ahash_hmac_setkey(struct crypto_ahash *tfm, const u8 *key,
@@ -470,7 +537,8 @@ static int qce_ahash_register_one(const struct qce_ahash_def *def,
 	base = &alg->halg.base;
 	base->cra_blocksize = def->blocksize;
 	base->cra_priority = 175;
-	base->cra_flags = CRYPTO_ALG_ASYNC | CRYPTO_ALG_KERN_DRIVER_ONLY;
+	base->cra_flags = CRYPTO_ALG_ASYNC | CRYPTO_ALG_ALLOCATES_MEMORY |
+			  CRYPTO_ALG_KERN_DRIVER_ONLY;
 	base->cra_ctxsize = sizeof(struct qce_sha_ctx);
 	base->cra_alignmask = 0;
 	base->cra_module = THIS_MODULE;
@@ -527,4 +595,5 @@ const struct qce_algo_ops ahash_ops = {
 	.register_algs = qce_ahash_register,
 	.unregister_algs = qce_ahash_unregister,
 	.async_req_handle = qce_ahash_async_req_handle,
+	.restore_req = qce_ahash_restore_req,
 };
diff --git a/drivers/crypto/qce/sha.h b/drivers/crypto/qce/sha.h
index cb822fc334dc187cf1c66e2a332822a596ebcef3..84fbcb5acc00fbe1c976fa932b97de614a21efc0 100644
--- a/drivers/crypto/qce/sha.h
+++ b/drivers/crypto/qce/sha.h
@@ -8,6 +8,7 @@
 
 #include <crypto/scatterwalk.h>
 #include <crypto/sha2.h>
+#include <linux/scatterlist.h>
 
 #include "common.h"
 #include "core.h"
@@ -28,7 +29,8 @@ struct qce_sha_ctx {
  * @flags: operation flags
  * @src_orig: original request sg list
  * @nbytes_orig: original request number of bytes
- * @src_nents: source number of entries
+ * @src_nents: source table entry count before DMA mapping
+ * @src_tbl: owned source table bounded to the hardware input length
  * @byte_count: byte count
  * @count: save count in states during update, import and export
  * @first_blk: is it the first block
@@ -47,6 +49,7 @@ struct qce_sha_reqctx {
 	struct scatterlist *src_orig;
 	unsigned int nbytes_orig;
 	int src_nents;
+	struct sg_table src_tbl;
 	__be32 byte_count[2];
 	u64 count;
 	bool first_blk;

-- 
2.43.0

