Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841615;
	b=RoOzKjnGqqTC5SNdhYN3FD4yZysNTN9oV7shEm15g370FfCKH38HmKGxpZFKZZeIPQxh
	 CJTKNKKPmUpmrLMgcaY/WDsYbJ+eERyGSiqn8KYGhtOd/Yp3LZO9Bt2JlmUzmV7/WXnkG
	 As+MECDmqti6faPSNz36Yv2n5JlwoX7ewk30WeYcfqjoEpRWNZdQWdJ68mEC/IeY91REn
	 WoO9QIeTeSG5o5YxqhiKEaWcNqk1yPogv/deeYwnTZZWCXBp639DyugXvNZSYQJek+ROB
	 HcClDZpwztBUmBq5Zd3kJckUUWZ4p3w/ou3ub/OzzAIBdy2IicCX9Hlvz9DtdL+KA2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841615;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hmtaWio7eBv2WrsqUfUAvAFbpfuB1mjelgfhPgid54Q=;
	b=dud+zlbZM9+zxI909DUHfF/ao5iC5WZSqWLMunkJJR8VS6TQSiSGlPRe9CCi1zK5gFcc
	 ItyLA6IA0+ye9jlPJxw5o3L+zjKZkaKa/GXMIv95i6OgPxfJkpUcbhmKyuOqVI/tK2vbR
	 JddKKRItgEVtS9MOd1Nys0NL5F7Cddy8BEHjEalFZrFcKSmYKM5gCLDilS532+HQ8Am92
	 PtymJQzdycJb5cilHmcfODb0rOshCtiaOeYG90NqttR0iSylp4FfsNhF9w5sOpo1yBal2
	 4eFNCd7uP+a7ndOITEL+SqIH7aXEf1ZQ/WoOwR+jlw3M7+ekhXTe81ggM7BsIWi2CnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EPZ+otnX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h9GzkqYT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF91606A685
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 18:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AF91606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EPZ+otnX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h9GzkqYT
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9H5rkV2749085
	for <linux-crypto@vger.kernel.org>; Wed, 9 Dec 2026 18:40:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hmtaWio7eBv2WrsqUfUAvAFbpfuB1mjelgfhPgid54Q=; b=EPZ+otnX2+VT6024
	ch+KL9D+vA/ZW/k8lAOG04vtkdGtRgQ2XHPVQ5/KutwLz1v+k92svpBaVnmj+Ux3
	rqBZoyPF0VX0ZloB+T4fhp6n+hyUw7kfkxZXU36vbVFwWt7vficcCpIsSUmIEETO
	sTVC1Rr4e+4sjyXDrCQjBgsYyVSnhPMwYU5BTlO3jt/Ki97xbPr5RueCTJkc1nJE
	4UNbV7sKvt2B2bEqHzvXfplEMmAQRU4653DxIN7GlF5MfgkS7xZ48IGwxAu4a9pk
	3uzh98nEUuQMjAx9WJlxWn5bQ4sONdeTqsYvNU8Gzz2lsakC/mbtBLsDuNNy0uvs
	/lYtcA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3b8ju4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 18:40:13 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41b099809so1069290a91.1
        for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 10:40:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796841612; x=1797446412; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hmtaWio7eBv2WrsqUfUAvAFbpfuB1mjelgfhPgid54Q=;
        b=h9GzkqYTfL9trceWGKT6xCd324sH4HRMXoSB7ojaM+xzVA8l71wbNTSzTggXZCDifv
         0S+NXUWwQvlVmnfS+rhUFwaaL+sMP7MD0rieroMcOG2IdBNFUBk1eLGz5MDP2sUKIAM6
         pMOul9RlfJ1MNAoZ2Co07P/p/vidu9/g5grQxNO0LtUQq35TOKPadQ27oFsorsOfk4Ah
         pvRJ6KV4qN4cWxWMmGbxQ/RqVBO6kpDx+nTayviPcbvqzlgumdVb0hmZjHoSaKMzt2SJ
         DfbVuevBkZfHb/bJuElFNYxd1dn+3Ry0GqHPQI7TARw3vu6suHNAVk8V0dYZZlJ1Jezu
         dxtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841612; x=1797446412;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hmtaWio7eBv2WrsqUfUAvAFbpfuB1mjelgfhPgid54Q=;
        b=Rqfi5h/VJ0bN6zm2HYrutzp5RaR2eHPef3j7woRm3lEEpRwcCQ7Bt4l0cninRECJL5
         1oKV/kP2muRkM91kA3BpXl8AYkxIyMVbbLMl3f+UfHi9dcQg7Hjy2QBHVOHl+zcaXfka
         nBGGo/33AfNGdRZ5XKkZ/2R6pXUiscpEV3WIOYWQnH7MMakxfoUrf900JblEL7nwsgOh
         Ofz/BhLEPm7koX3SDRtBzW6YDiwIFlo+jY8bUPeiaEJDx9uBsbxi7s0hvarvrwsJScih
         K3/702lgRDOH7tPup292Fe9wkRQhQrKFKLXMOz1aP77pcMDMcnkD0QZQAQgoP5QcNwcx
         D5oA==
X-Forwarded-Encrypted: i=1; AL+hErEliWkERDkdmoaWbpLN47sjSBIzdKGcs0CQHgl6g+/ZufhQG4YJ+plSbH3v8C5c4Gbd4DvWRpBKTjoorZQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEv4Y5CvNMLg3FnHVr5pmoz6yaTHKhHhqolZGrIIDYlAyPzRvSS
	UnDjZ3GTZ3UWdfq45706S9RxPiUD9taMYe7rF4e4U/nRHidvECqR1ixa6VXxU+pbjPxBgsM8Bi8
	lbHTPbEcgV7QkkoX/PU1QqGiDyr76RgoOAaGOdujAvI3Ts+yJMlHLmzzpALiwbqPNMFM=
X-Gm-Gg: AZFdTZc1vgPe172BB6wV1AZUQgD3dlj9aB/1ZC1ZSDsVr3T0vYQ5m67A760jgvTiW39
	hL8nKHGR1wspCfO0Z3oPmG658d/zJIK9Crdrym7vcKArkZLVypnpIno+ope8sKeIwHq2zJF5tQQ
	V8JpmKBvZ4PunP1EMMGrdhRMnYLrpsv7tsaGoqlTPvr98Apzc1idhF9dxjiIojXWvW8kMjMsHf+
	SJh9sXqrN8tPcx6C/g9cSvtMP4jbUb/8dZGAKHIgwEN3M4gnba5R9D9+tUCsHarTdtBf1nkE603
	MMo3Kovm8s2P3bLXqCNU+uQ+HLjFAcyJncVgj+zM80MeMos8OzZcedurnkQ7O4FjNET9QJrlyA7
	rmuCfsWCwXB6MKAJWHLGlCbB8BTLh4guWwtMkIxBOZUcPejA99XIpT5CWLhTKW/Y/lKFYNZ8ylP
	vtP/OT595xmmfBrYLheAhkOEcBhd3Tqpu5zUfYH9397MqTLg==
X-Received: by 2002:a17:90b:4b8d:b0:3b3:ae0b:4e01 with SMTP id 98e67ed59e1d1-3b86f6ce7a0mr4023939a91.13.1796841612179;
        Wed, 09 Dec 2026 10:40:12 -0800 (PST)
X-Received: by 2002:a17:90b:4b8d:b0:3b3:ae0b:4e01 with SMTP id 98e67ed59e1d1-3b86f6ce7a0mr4023914a91.13.1796841611633;
        Wed, 09 Dec 2026 10:40:11 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcd79224sm2299191b3a.56.2026.12.09.10.40.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:40:11 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 02:39:29 +0800
Subject: [PATCH v2 1/8] crypto: qce: Limit SM8850 revision 2 BAM FIFOs to 4
 KiB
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
Message-Id: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-1-0031e63a95bc@oss.qualcomm.com>
References: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com>
In-Reply-To: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796841602; l=11506;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=WznJpP2eb2c4/MTQxWODvde3OYAUrLeVnAc9NNne4vM=;
 b=9GqXKLGYPLaj9iFBkibH+PoxByei4Glh9G3EZTYenKf27EIXoX0CKdgjxPsw9Z9eGMJsH22qx
 3zV3B+HfdW8DCCVfYHNChqTn6jQB1ZA5H1n5Gtcj1yMzNJrr+MbQU/H
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfX64tD1en5MoJG
 knn+dKYyyGqzN4uCDKu50HcHHde4cJFTQzSOskLgsTKRCXFlpBlkpQ0HsDfm+OU2KIWJLc3+GSb
 OQVVCQjLdkJ4YGiITAWFdc7R1BXBO8w=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b19a08d cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=KttZL6DuQzzNC6ZAmhQA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: 8rN7YsNWuITcz7zIkrkgl6gcrE1qIrQm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfX3i1Gb2yDA3tE
 8M3+9tMplygUqBFG4QvfgndJ4ftYpoZBPEnY7dESQVO+NsAuJTRvzw4zFI4yOaF4bPfMiQTJXvT
 dM2I3cIHI0dZTuL/vC83m3x5X1HMzjxhPbVYXXDs4j43NRNjkBiZf/nGfaAVYyGYZcCjkRGIXyI
 A1OBLotoyayGKtnLhkLpFSYqwAXoreudLYEgYXpOXvyqJMpIpzK4ZW+q57KeDXmenqVIPC/rgLE
 KgJX65BlK4SZsprD/HGuVyRbAxRMPoourIP1IVqrTI9XW8pLCgNMbs3RAntQUD122Ue8Ft41rYT
 VQzHs8CYkC2cIY/iBGYkCV5gFfjpKQPXts6gFUQGr2TjXb59rFYn6vSVeGeMTz4IEqw9L8BQ5w2
 fTn53RSI4ebkhQZIB2OBIY1ZPRQtl1PxD69/+udBNIPF9dRYiWDzRryLl2hse96PgOzqLrLI2kW
 Ln+FUmMZqVbAgF+ypuw==
X-Proofpoint-ORIG-GUID: 8rN7YsNWuITcz7zIkrkgl6gcrE1qIrQm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090070

SM8850 revision 2 requires 4 KiB descriptor FIFOs for the QCE BAM pipes.
Programming the driver's default FIFO size can cause an SMMU fault and
leave automatic crypto selftests waiting for DMA completion.

Allow a BAM client to select the descriptor FIFO size before the pipe
is initialized. Use the configured size for descriptor placement,
wraparound and consumed-descriptor accounting. Request an intermediate
interrupt when an explicitly sized ring cannot hold an entire EOT
transaction, so that the remaining descriptors can be queued.

Select 4 KiB for QCE on SM8850 revision 2 and retain the existing default
for other platforms. Reject size changes on an initialized or busy pipe.

Prepared with assistance from OpenAI Codex.

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
---
 drivers/crypto/qce/dma.c         | 41 +++++++++++++++++++--
 drivers/dma/qcom/bam_dma.c       | 77 +++++++++++++++++++++++++++++++---------
 include/linux/dma/qcom_bam_dma.h | 12 +++++++
 3 files changed, 111 insertions(+), 19 deletions(-)

diff --git a/drivers/crypto/qce/dma.c b/drivers/crypto/qce/dma.c
index 0df06e2903f06f8b966fa58befb26efd5bc50a68..7ec08218f6f08e069f737295ed12ca68aef0dbbf 100644
--- a/drivers/crypto/qce/dma.c
+++ b/drivers/crypto/qce/dma.c
@@ -5,10 +5,43 @@
 
 #include <linux/device.h>
 #include <linux/dmaengine.h>
+#include <linux/dma/qcom_bam_dma.h>
+#include <linux/sizes.h>
+#include <linux/sys_soc.h>
 #include <crypto/scatterwalk.h>
 
 #include "dma.h"
 
+static const struct soc_device_attribute qce_crypto6_r2_soc[] = {
+	{ .machine = "SM8850", .revision = "2.*" },
+	{ }
+};
+
+static int qce_dma_configure_fifo(struct device *dev, struct qce_dma_data *dma)
+{
+	struct bam_fifo_config fifo = { .desc_fifo_size = SZ_4K };
+	struct dma_slave_config cfg = {
+		.direction = DMA_MEM_TO_DEV,
+		.peripheral_config = &fifo,
+		.peripheral_size = sizeof(fifo),
+	};
+	int ret;
+
+	if (!soc_device_match(qce_crypto6_r2_soc))
+		return 0;
+
+	ret = dmaengine_slave_config(dma->rxchan, &cfg);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to configure RX FIFO\n");
+	cfg.direction = DMA_DEV_TO_MEM;
+	ret = dmaengine_slave_config(dma->txchan, &cfg);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to configure TX FIFO\n");
+
+	dev_info(dev, "QCE BAM descriptor FIFOs: 4096 bytes per pipe\n");
+	return 0;
+}
+
 static void qce_dma_release(void *data)
 {
 	struct qce_dma_data *dma = data;
@@ -34,18 +67,22 @@ int devm_qce_dma_request(struct device *dev, struct qce_dma_data *dma)
 		goto error_rx;
 	}
 
+	ret = qce_dma_configure_fifo(dev, dma);
+	if (ret)
+		goto error_release_rx;
+
 	dma->result_buf = kmalloc(QCE_RESULT_BUF_SZ + QCE_IGNORE_BUF_SZ,
 				  GFP_KERNEL);
 	if (!dma->result_buf) {
 		ret = -ENOMEM;
-		goto error_nomem;
+		goto error_release_rx;
 	}
 
 	dma->ignore_buf = dma->result_buf + QCE_RESULT_BUF_SZ;
 
 	return devm_add_action_or_reset(dev, qce_dma_release, dma);
 
-error_nomem:
+error_release_rx:
 	dma_release_channel(dma->rxchan);
 error_rx:
 	dma_release_channel(dma->txchan);
diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index e62e411dc8f8b24ecb9443b0c7eafb73ecfe8f01..d8d99797c898cbdf052e29189249987e941c787d 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -33,6 +33,8 @@
 #include <linux/interrupt.h>
 #include <linux/io.h>
 #include <linux/kernel.h>
+#include <linux/dma/qcom_bam_dma.h>
+#include <linux/log2.h>
 #include <linux/module.h>
 #include <linux/of_address.h>
 #include <linux/of_dma.h>
@@ -369,10 +371,8 @@ static const struct reg_offset_data bam_v2_0_reg_info[] = {
 #define P_SW_OFSTS_MASK		0xffff
 
 #define BAM_DESC_FIFO_SIZE	SZ_32K
-#define MAX_DESCRIPTORS (BAM_DESC_FIFO_SIZE / sizeof(struct bam_desc_hw) - 1)
 #define BAM_FIFO_SIZE	(SZ_32K - 8)
-#define IS_BUSY(chan)	(CIRC_SPACE(bchan->tail, bchan->head,\
-			 MAX_DESCRIPTORS + 1) == 0)
+#define IS_BUSY(chan)	(bam_fifo_space(chan) == 0)
 
 struct bam_chan {
 	struct virt_dma_chan vc;
@@ -388,6 +388,7 @@ struct bam_chan {
 	/* fifo storage */
 	struct bam_desc_hw *fifo_virt;
 	dma_addr_t fifo_phys;
+	unsigned int fifo_size;
 
 	/* fifo markers */
 	unsigned short head;		/* start of active descriptor entries */
@@ -402,6 +403,18 @@ struct bam_chan {
 	struct list_head node;
 };
 
+static unsigned int bam_fifo_slots(struct bam_chan *bchan)
+{
+	return bchan->fifo_size / sizeof(struct bam_desc_hw);
+}
+
+static unsigned int bam_fifo_space(struct bam_chan *bchan)
+{
+	/* Preserve the legacy accounting for the default 32760-byte FIFO. */
+	return CIRC_SPACE(bchan->tail, bchan->head,
+			  roundup_pow_of_two(bam_fifo_slots(bchan)));
+}
+
 static inline struct bam_chan *to_bam_chan(struct dma_chan *common)
 {
 	return container_of(common, struct bam_chan, vc.chan);
@@ -530,8 +543,8 @@ static void bam_chan_init_hw(struct bam_chan *bchan,
 	 */
 	writel_relaxed(ALIGN(bchan->fifo_phys, sizeof(struct bam_desc_hw)),
 			bam_addr(bdev, bchan->id, BAM_P_DESC_FIFO_ADDR));
-	writel_relaxed(BAM_FIFO_SIZE,
-			bam_addr(bdev, bchan->id, BAM_P_FIFO_SIZES));
+	writel_relaxed(bchan->fifo_size,
+		       bam_addr(bdev, bchan->id, BAM_P_FIFO_SIZES));
 
 	/* enable the per pipe interrupts, enable EOT, ERR, and INT irqs */
 	writel_relaxed(P_DEFAULT_IRQS_EN,
@@ -613,8 +626,10 @@ static void bam_free_chan(struct dma_chan *chan)
 		goto err;
 	}
 
-	scoped_guard(spinlock_irqsave, &bchan->vc.lock)
+	scoped_guard(spinlock_irqsave, &bchan->vc.lock) {
 		bam_reset_channel(bchan);
+		bchan->fifo_size = BAM_FIFO_SIZE;
+	}
 
 	dma_free_wc(bdev->dev, BAM_DESC_FIFO_SIZE, bchan->fifo_virt,
 		    bchan->fifo_phys);
@@ -651,11 +666,31 @@ static void bam_free_chan(struct dma_chan *chan)
 static int bam_slave_config(struct dma_chan *chan,
 			    struct dma_slave_config *cfg)
 {
+	const struct bam_fifo_config *fifo = cfg->peripheral_config;
 	struct bam_chan *bchan = to_bam_chan(chan);
+	unsigned int fifo_size;
+
+	if (fifo && cfg->peripheral_size != sizeof(*fifo))
+		return -EINVAL;
+	if (fifo && fifo->desc_fifo_size &&
+	    fifo->desc_fifo_size != SZ_512 && fifo->desc_fifo_size != SZ_4K)
+		return -EINVAL;
 
 	guard(spinlock_irqsave)(&bchan->vc.lock);
 
+	fifo_size = fifo && fifo->desc_fifo_size ? fifo->desc_fifo_size :
+		    bchan->fifo_size;
+	if (fifo_size != bchan->fifo_size &&
+	    (bchan->initialized || !list_empty(&bchan->desc_list) ||
+	     !list_empty(&bchan->vc.desc_issued) ||
+	     !list_empty(&bchan->vc.desc_submitted)))
+		return -EBUSY;
+
 	memcpy(&bchan->slave, cfg, sizeof(*cfg));
+	/* Do not retain the caller's peripheral configuration storage. */
+	bchan->slave.peripheral_config = NULL;
+	bchan->slave.peripheral_size = 0;
+	bchan->fifo_size = fifo_size;
 	bchan->reconfigure = 1;
 
 	return 0;
@@ -854,6 +889,7 @@ static u32 process_channel_irqs(struct bam_device *bdev)
 
 	for (i = 0; i < bdev->num_channels; i++) {
 		struct bam_chan *bchan = &bdev->channels[i];
+		unsigned int fifo_slots;
 
 		if (!(srcs & BIT(i)))
 			continue;
@@ -869,10 +905,12 @@ static u32 process_channel_irqs(struct bam_device *bdev)
 				       P_SW_OFSTS_MASK;
 		offset /= sizeof(struct bam_desc_hw);
 
-		/* Number of bytes available to read */
-		avail = CIRC_CNT(offset, bchan->head, MAX_DESCRIPTORS + 1);
+		fifo_slots = bam_fifo_slots(bchan);
+		/* Number of descriptors consumed by hardware. */
+		avail = CIRC_CNT(offset, bchan->head,
+				 roundup_pow_of_two(fifo_slots));
 
-		if (offset < bchan->head)
+		if (!is_power_of_2(fifo_slots) && offset < bchan->head)
 			avail--;
 
 		list_for_each_entry_safe(async_desc, tmp,
@@ -883,7 +921,7 @@ static u32 process_channel_irqs(struct bam_device *bdev)
 
 			/* manage FIFO */
 			bchan->head += async_desc->xfer_len;
-			bchan->head %= MAX_DESCRIPTORS;
+			bchan->head %= fifo_slots;
 
 			async_desc->num_desc -= async_desc->xfer_len;
 			async_desc->curr_desc += async_desc->xfer_len;
@@ -1034,7 +1072,7 @@ static void bam_start_dma(struct bam_chan *bchan)
 	struct bam_desc_hw *fifo = PTR_ALIGN(bchan->fifo_virt,
 					sizeof(struct bam_desc_hw));
 	int ret;
-	unsigned int avail;
+	unsigned int avail, fifo_slots;
 	struct dmaengine_desc_callback cb;
 
 	lockdep_assert_held(&bchan->vc.lock);
@@ -1046,6 +1084,7 @@ static void bam_start_dma(struct bam_chan *bchan)
 	if (ret < 0)
 		return;
 
+	fifo_slots = bam_fifo_slots(bchan);
 	while (vd && !IS_BUSY(bchan)) {
 		list_del(&vd->node);
 
@@ -1060,8 +1099,7 @@ static void bam_start_dma(struct bam_chan *bchan)
 			bam_apply_new_config(bchan, async_desc->dir);
 
 		desc = async_desc->curr_desc;
-		avail = CIRC_SPACE(bchan->tail, bchan->head,
-				   MAX_DESCRIPTORS + 1);
+		avail = bam_fifo_space(bchan);
 
 		if (async_desc->num_desc > avail)
 			async_desc->xfer_len = avail;
@@ -1084,15 +1122,19 @@ static void bam_start_dma(struct bam_chan *bchan)
 		 *  - If a callback completion was requested for this DESC,
 		 *     In this case, BAM will deliver the completion callback
 		 *     for this desc and continue processing the next desc.
+		 * Explicitly sized rings also need an interrupt for partial
+		 * batches whose final EOT descriptor is not queued yet.
 		 */
 		if (((avail <= async_desc->xfer_len) || !vd ||
 		     dmaengine_desc_callback_valid(&cb)) &&
-		    !(async_desc->flags & DESC_FLAG_EOT))
+		    (!(async_desc->flags & DESC_FLAG_EOT) ||
+		     (bchan->fifo_size != BAM_FIFO_SIZE &&
+		      async_desc->num_desc > async_desc->xfer_len)))
 			desc[async_desc->xfer_len - 1].flags |=
 				cpu_to_le16(DESC_FLAG_INT);
 
-		if (bchan->tail + async_desc->xfer_len > MAX_DESCRIPTORS) {
-			u32 partial = MAX_DESCRIPTORS - bchan->tail;
+		if (bchan->tail + async_desc->xfer_len > fifo_slots) {
+			u32 partial = fifo_slots - bchan->tail;
 
 			memcpy(&fifo[bchan->tail], desc,
 			       partial * sizeof(struct bam_desc_hw));
@@ -1106,7 +1148,7 @@ static void bam_start_dma(struct bam_chan *bchan)
 		}
 
 		bchan->tail += async_desc->xfer_len;
-		bchan->tail %= MAX_DESCRIPTORS;
+		bchan->tail %= fifo_slots;
 		list_add_tail(&async_desc->desc_node, &bchan->desc_list);
 	}
 
@@ -1226,6 +1268,7 @@ static void bam_channel_init(struct bam_device *bdev, struct bam_chan *bchan,
 	u32 index)
 {
 	bchan->id = index;
+	bchan->fifo_size = BAM_FIFO_SIZE;
 	bchan->bdev = bdev;
 
 	vchan_init(&bchan->vc, &bdev->common);
diff --git a/include/linux/dma/qcom_bam_dma.h b/include/linux/dma/qcom_bam_dma.h
index d9d07a9ab313288a5a35dbdeb358e7cf7858bbd4..32a321ca0043e3914aae625113bdcacade3f3f82 100644
--- a/include/linux/dma/qcom_bam_dma.h
+++ b/include/linux/dma/qcom_bam_dma.h
@@ -37,6 +37,18 @@ enum bam_command_type {
 	BAM_READ_COMMAND,
 };
 
+/**
+ * struct bam_fifo_config - Per-channel descriptor FIFO configuration
+ * @desc_fifo_size: FIFO size in bytes, either 512 or 4096. Zero keeps the
+ *                 current size. Configure before initializing the channel.
+ *
+ * Pass through dma_slave_config.peripheral_config with peripheral_size set
+ * to sizeof(struct bam_fifo_config). The provider consumes it synchronously.
+ */
+struct bam_fifo_config {
+	u32 desc_fifo_size;
+};
+
 /*
  * prep_bam_ce_le32 - Wrapper function to prepare a single BAM command
  * element with the data already in le32 format.

-- 
2.43.0

