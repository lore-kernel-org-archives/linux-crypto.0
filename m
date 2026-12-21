Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854826;
	b=qRVngXIeWAEgo3IB4oAA8LSlqzxbFHqAAjLLQQMN6kyMaSW4Ak2vBYNiOwMEZ9jRnGhu
	 yvPGMEzeS96rOYV+5+fwwrrQfWWScTdYVku1kt/rM7DpDJWp04FcTjK24WUmQCrfR5Ox/
	 LVGsUdzfL7O7BxdkwJwJanzFrXlk9VVrGPYGzZDUnLCMTHBLHKWckWa1g0Uz4Dsa3S+xY
	 bLbDxJZwCDeMtBYtazT3n2KGo7RyfCmmH07RcQU39hXTH8lRIYAdp2tP3P1Md3CxyHO52
	 xXWj2UaMmuCPm4LkLiE9olJqBcsVizaYBfAF+WgPd5kTdv/Phfl9vpmFkVPxL9Vnf6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854826;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=USu/9F0LLIdaNnzc5RZ1a6UtwUndWC/otvqEaR+4Nhc=;
	b=pIN/m2l98h9nMPvU/QCUU4EhfHhc7EsECIds3tzkFYAiuLvBF0QL3K6a0YAXqpIxtClu
	 s06zmmZs3C1iEScE4s2VjAtenMRL2FD232ebcptIsT9zNRsObqr78+/uU18seaG5hmlcx
	 bHrEzqouOvMDRld9FEFX3jP+H0ZeaP83UmqaSs7do/zSucbreMzmZML8Tt+oiKt5rEtoW
	 zK7ySSqMPXnHaaGhShJR8RebE4iDlR3llf4eGcXpu0LE2phz11dWF1coTus8ZvaKlL4sh
	 HLbgbpQGcDtn0go7pdHuIjZ2Zm2rJnJUbCPv7C4AxMrGsPfkOJMNgUo+tAjID9ONIXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="PQvBY/2z";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gpFj+MuS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C30606A332
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 12:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67C30606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PQvBY/2z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gpFj+MuS
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVCSI1886795
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 12:07:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	USu/9F0LLIdaNnzc5RZ1a6UtwUndWC/otvqEaR+4Nhc=; b=PQvBY/2zRJ08ogf/
	1U0iEDJ27YrFvcjX1X252vR/5Nn91ncCwy7EcF6rJyrxyZMWyPvMcQW6cex7R/Ol
	76qc/6nRdaL8Tqq9LMmZhfd4YWVhzK7MAnuaWywCpjyHmiQiZT99H3yzy1LoDIiR
	79x8o4dC6tKWv6TTxGNa6WukteZlMC+4HXNLyLNppFKH7SRgH57kWJ+QsKNFpF3v
	laNegf6pLre4gd6UDGR1NUwuaFMI4pRRI7+pwmiiBu/K8WrFwcZ+lZFASMEJgmgn
	JnNPDPabnxcfMbEekLttUfvP0Te7jEfDZprOZnZ5rt54ErFRrfPa3fSRkj1zhUGB
	ujjXzg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xgkaq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 12:07:05 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f747a69ac6so4804755ad.0
        for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 04:07:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797854824; x=1798459624; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=USu/9F0LLIdaNnzc5RZ1a6UtwUndWC/otvqEaR+4Nhc=;
        b=gpFj+MuSTQk/80Vku7ZkJm3Z6dfoA85k0bioLxqFR3rMfYZjzCOGjnI0cU7ENkHRZs
         D2hcfuJWSwAYvFsKjWQ07id4o0NBKyogdtGenR14XMr3qF2fGBztcTOpF60w6kXBpopy
         k/Uqj1YsbQo9AQ/dJBUAKb9q4rxeS1OU6/g3z1N4u7z3EhNcmcClRPiqx+/IHxXC6SMO
         SHLdZP6PhACc6Gsc3cPpUAMfY6LDf0ipZyh0KfBWfVyrwxBIJthPDIGu1pkvV60TQFRT
         d5Cr4PIG/a4edNi8g2dlcZvHgfmST0//G0wRIGQZusMM2pbP29BsRkWFVByuIAm5tbrG
         H7cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854824; x=1798459624;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=USu/9F0LLIdaNnzc5RZ1a6UtwUndWC/otvqEaR+4Nhc=;
        b=SLUiso/KrexpZCzK7v2vizg4p6i/BeSPdxFfSlyLDonqyTAbcgEg9TrZmT38KaSHcx
         iIlbNXwOYU1qwnaigQ4eX0zZ+pQnHkW5DM9DhNbNt/0tmMEsSPsTRPsAmNf8jISVJsVa
         Euu8r+1rVsWn0MmQYxMxiW0zRBGz3dVWUBd+agQvlg/g85gDigJF3I4E1I139te9uFnk
         kEjpXYgp716Rw3//WJj7jcIKPxDGzr5BqI7CJkOuOhOMq0a4nitCI6CIRPTAkq41uoR/
         4sIb/XZsaabv7mqqxY44forGbUuMepXChg7UjAQO0vxpRJULS91RN+pT8UJWq4ZSQVT3
         ofzw==
X-Forwarded-Encrypted: i=1; AL+hErH2rjbGeO59VeobSBn/skB/AJBWNsqs/kJSsZk7BwLmVxmrn2HbKs5CbkIvbs4Zw+EBwVy9iO+rPWNzk2s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoDEzyaI0Y+cvEmbn2tYV1FKoqPitGrLOuRJFoyEdPe8tUFaGp
	CigewUb1D87oxCANKD/Wpb1RlSCZ+wTssMY5yi4xz/f8BvlEKZ8q3Z+ApCIJb5GdF84ki7UQ+Hd
	A5UTabmP3eTy3du0xAMlljWxCE1Unogt4Jzn+cTa6y0skYuXlr8PZeSwq5ZkRlrtM4AM=
X-Gm-Gg: AZFdTZcykfkNO+/WZPRmwsY6WBIuhGtklbOMYrbtBmacM2xZeiEUlXOajqSdHnYNVcm
	phXJL8G4Ta+/81Co0nE8SEfdswamtzRcyW3eG7K5f1za95XOh2xQ5YB3zdU8YWbztql9x5D1mvi
	HC/lPSdY1D96KdRx+n9bqSsIVl4N+ntbEz59pgmyJyX/ZLRY5XeV6RUPT5jeEI1OMeA+psn1V9j
	edc3/6XAUJgQs8ok2sFisfRKQJBNV67YhOBzdr7OSr8FBpCZjQ08jtn1oIBJDxWta6npfKU9ZAX
	fsjf29yLMQek6WXYBRyVYLi9eH1dGaUEb4Hc1g68F64k5WUHm+7yND43CDmEqn7HBSoKMpWkKuh
	VoZOpJ5F/F4qxOUc2j83uK36gKXRBDUSMz/ItZqy7D0PoZM4X/RNSaIXJwuEuC83Kq2bIsW+VSR
	2NEKuiui/jzJblnLMswtkfKPajL7h37FvCpQx9qW6jmn7EFffASQ4yoIl2
X-Received: by 2002:a17:903:983:b0:2f7:2a25:633a with SMTP id d9443c01a7336-2f72a256606mr24776925ad.60.1797854823990;
        Mon, 21 Dec 2026 04:07:03 -0800 (PST)
X-Received: by 2002:a17:903:983:b0:2f7:2a25:633a with SMTP id d9443c01a7336-2f72a256606mr24776575ad.60.1797854823384;
        Mon, 21 Dec 2026 04:07:03 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52a056sm44711935ad.69.2026.12.21.04.06.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:07:03 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 20:06:28 +0800
Subject: [PATCH v4 3/9] dmaengine: qcom: bam: Initialize idle pipes from
 slave config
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
Message-Id: <20261221-codex-qce-dma-bounds-upstream-20261201-v4-3-86b03b18ed33@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797854806; l=11547;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=Ve2W3OP1MCxYIhYYh7UDCYPsPX84JAFrPpOCPix4Mhw=;
 b=QHVqiUO3akYkRUV9boIQikQlD41rhmosaXlkABNibTUdsioaZ1QXSJpcoYMTvGOHBOuxd3WqW
 PSwoKpJa9ZpDhHZ0E1BheBRDaKBjL2oplOsxKFU3BUmeMSyk/d38f9K
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b291669 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Tjp9F6KAytEq2yQ_odMA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: s0IFY9eztHO5_A6mle8BU9DmwAeH9KTj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfXzYnP4SXVwCm0
 MzrmH/jzHL4Oh5NQAOLoUsRbmTzQO1cDKMyZf7HBeeQQCHLlwnfgjcEaUZGTPDIRGs/FiZUUHn0
 fmLoTB0iJDxmu9BwP7eoDnwkMvsbjCdZiKAN5DhzFINwM0NhwJ+xpEgloML7m6xUadplZAysETZ
 Jve0uKLYq7hOZu8gfsmoBevojG0INAXoxTMuiXKJHC80slvXQxAoynjSHj40KmOki3KIC89Bdhe
 sRM0lLCj37fU9hkbrzNR3PKlHXqY4sVJFqUiAxYyf/DqE+GycsSexXoAYyPmnrl9T2RPUpR09Na
 VsWqs1EarR6eRat4HtnzFySy2wELxoqCtu+kpxkJNI9D9pq3ETS3xoYhRbaqWmUSZJQIY0S3u4l
 Ee7BG96vI7hjUkL2lHOrcEvAGZ9DTPcq70R7sGABb85TdtEgQJStAvj0Z4sYR1vZVPACnWJ2lo9
 HCvcuz1M4OO7an+ujoA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfXznRqG8gCzUiS
 dnYXPBobNfihzY8cWlwlP9WmNbq7dJRldpofma0TKXAqSyYQSK6Jb7z5EDFtj9UTNqpiABLR68q
 GIjRAQfBHs1PKGsDePAAkMxzF2E0hT8=
X-Proofpoint-GUID: s0IFY9eztHO5_A6mle8BU9DmwAeH9KTj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210030

BAM initializes a pipe when issue_pending() starts the first transfer.
Crypto6 needs an enabled pipe before programming the crypto engine,
but data descriptors must not be advertised until that programming is
complete. Preparing and submitting a software descriptor does not
initialize the pipe.

Allow an optional peripheral configuration to initialize an allocated,
idle pipe without issuing a data event. Take the runtime PM reference
outside the channel lock and read back the pipe-enable write before
returning to the client.

This peripheral-only configuration preserves ordinary slave settings,
including when it only requests a FIFO size. Clients configure those
settings separately without peripheral_config; that ordinary path keeps
its existing behavior.

Validate the fixed direction and publish the descriptor under one
channel-lock acquisition. Use a locked virtual-DMA preparation helper
so a rejected descriptor is never visible to termination, and free it
outside the lock. Reset the paused state with the hardware pipe.

Link: https://lore.kernel.org/all/sashiko-outbox-269748@kernel.org/

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

---
Changes in v4:
- Validate and publish under one lock using vchan_tx_prep_locked().
- Remove post-publication descriptor access and the second lock cycle.
- Clear paused when resetting the pipe.
- Explain the peripheral-only contract in the permanent description.
Changes in v3:
- Add BAM readback and direction validation; preserve slave parameters.
---
 drivers/dma/qcom/bam_dma.c       | 109 +++++++++++++++++++++++++++++++--------
 drivers/dma/virt-dma.h           |  34 +++++++++---
 include/linux/dma/qcom_bam_dma.h |  12 +++++
 3 files changed, 128 insertions(+), 27 deletions(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index d8d99797c898cbdf052e29189249987e941c787d..b52ee3b49dae6fe45f520dbedcaf5db6bbc59c24 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -394,6 +394,8 @@ struct bam_chan {
 	unsigned short head;		/* start of active descriptor entries */
 	unsigned short tail;		/* end of active descriptor entries */
 
+	bool config_initialized;		/* direction fixed by slave config */
+	enum dma_transfer_direction config_direction;
 	unsigned int initialized;	/* is the channel hw initialized? */
 	unsigned int paused;		/* is the channel paused? */
 	unsigned int reconfigure;	/* new slave config? */
@@ -519,6 +521,7 @@ static void bam_reset_channel(struct bam_chan *bchan)
 
 	/* make sure hw is initialized when channel is used the first time  */
 	bchan->initialized = 0;
+	bchan->paused = 0;
 }
 
 /**
@@ -564,6 +567,8 @@ static void bam_chan_init_hw(struct bam_chan *bchan,
 		val |= P_DIRECTION;
 
 	writel_relaxed(val, bam_addr(bdev, bchan->id, BAM_P_CTRL));
+	/* Complete pipe enable before the client programs another device. */
+	readl(bam_addr(bdev, bchan->id, BAM_P_CTRL));
 
 	bchan->initialized = 1;
 
@@ -629,6 +634,7 @@ static void bam_free_chan(struct dma_chan *chan)
 	scoped_guard(spinlock_irqsave, &bchan->vc.lock) {
 		bam_reset_channel(bchan);
 		bchan->fifo_size = BAM_FIFO_SIZE;
+		bchan->config_initialized = false;
 	}
 
 	dma_free_wc(bdev->dev, BAM_DESC_FIFO_SIZE, bchan->fifo_virt,
@@ -655,45 +661,93 @@ static void bam_free_chan(struct dma_chan *chan)
 	pm_runtime_put_autosuspend(bdev->dev);
 }
 
+static int bam_configure_channel(struct bam_chan *bchan,
+				 struct dma_slave_config *cfg,
+				 const struct bam_fifo_config *fifo)
+{
+	unsigned int size = fifo && fifo->desc_fifo_size ?
+			    fifo->desc_fifo_size : bchan->fifo_size;
+	bool initialize = fifo && fifo->initialize;
+
+	lockdep_assert_held(&bchan->vc.lock);
+
+	if (size != bchan->fifo_size &&
+	    (bchan->initialized || !list_empty(&bchan->desc_list) ||
+	     !list_empty(&bchan->vc.desc_issued) ||
+	     !list_empty(&bchan->vc.desc_submitted)))
+		return -EBUSY;
+	if (initialize) {
+		if (!bchan->fifo_virt)
+			return -ENXIO;
+		if (bchan->paused || bchan->head != bchan->tail ||
+		    !list_empty(&bchan->desc_list) ||
+		    !list_empty(&bchan->vc.desc_allocated) ||
+		    !list_empty(&bchan->vc.desc_issued) ||
+		    !list_empty(&bchan->vc.desc_submitted))
+			return -EBUSY;
+		if (bchan->initialized &&
+		    (!bchan->config_initialized ||
+		     bchan->config_direction != fifo->direction))
+			return -EBUSY;
+	}
+
+	/* FIFO and initialization requests do not replace slave parameters. */
+	if (!fifo) {
+		memcpy(&bchan->slave, cfg, sizeof(*cfg));
+		bchan->reconfigure = 1;
+	}
+	bchan->fifo_size = size;
+	if (initialize) {
+		if (!bchan->initialized)
+			bam_chan_init_hw(bchan, fifo->direction);
+		bchan->config_direction = fifo->direction;
+		bchan->config_initialized = true;
+	}
+
+	return 0;
+}
+
 /**
  * bam_slave_config - set slave configuration for channel
  * @chan: dma channel
  * @cfg: slave configuration
  *
- * Sets slave configuration for channel
- *
+ * An optional peripheral configuration can initialize an idle pipe before
+ * the peripheral is programmed. No descriptor is advertised to hardware.
  */
 static int bam_slave_config(struct dma_chan *chan,
 			    struct dma_slave_config *cfg)
 {
 	const struct bam_fifo_config *fifo = cfg->peripheral_config;
 	struct bam_chan *bchan = to_bam_chan(chan);
-	unsigned int fifo_size;
+	bool initialize;
+	int ret;
 
 	if (fifo && cfg->peripheral_size != sizeof(*fifo))
 		return -EINVAL;
+	initialize = fifo && fifo->initialize;
 	if (fifo && fifo->desc_fifo_size &&
 	    fifo->desc_fifo_size != SZ_512 && fifo->desc_fifo_size != SZ_4K)
 		return -EINVAL;
+	if (initialize && fifo->direction != DMA_MEM_TO_DEV &&
+	    fifo->direction != DMA_DEV_TO_MEM)
+		return -EINVAL;
 
-	guard(spinlock_irqsave)(&bchan->vc.lock);
-
-	fifo_size = fifo && fifo->desc_fifo_size ? fifo->desc_fifo_size :
-		    bchan->fifo_size;
-	if (fifo_size != bchan->fifo_size &&
-	    (bchan->initialized || !list_empty(&bchan->desc_list) ||
-	     !list_empty(&bchan->vc.desc_issued) ||
-	     !list_empty(&bchan->vc.desc_submitted)))
-		return -EBUSY;
-
-	memcpy(&bchan->slave, cfg, sizeof(*cfg));
-	/* Do not retain the caller's peripheral configuration storage. */
-	bchan->slave.peripheral_config = NULL;
-	bchan->slave.peripheral_size = 0;
-	bchan->fifo_size = fifo_size;
-	bchan->reconfigure = 1;
+	if (initialize) {
+		ret = pm_runtime_resume_and_get(bchan->bdev->dev);
+		if (ret < 0)
+			return ret;
+	}
+	{
+		guard(spinlock_irqsave)(&bchan->vc.lock);
+		ret = bam_configure_channel(bchan, cfg, fifo);
+	}
+	if (initialize) {
+		pm_runtime_mark_last_busy(bchan->bdev->dev);
+		pm_runtime_put_autosuspend(bchan->bdev->dev);
+	}
 
-	return 0;
+	return ret;
 }
 
 /**
@@ -714,6 +768,7 @@ static struct dma_async_tx_descriptor *bam_prep_slave_sg(struct dma_chan *chan,
 	struct bam_chan *bchan = to_bam_chan(chan);
 	struct bam_device *bdev = bchan->bdev;
 	struct bam_async_desc *async_desc;
+	struct dma_async_tx_descriptor *tx;
 	struct scatterlist *sg;
 	u32 i;
 	struct bam_desc_hw *desc;
@@ -767,7 +822,19 @@ static struct dma_async_tx_descriptor *bam_prep_slave_sg(struct dma_chan *chan,
 		} while (remainder > 0);
 	}
 
-	return vchan_tx_prep(&bchan->vc, &async_desc->vd, flags);
+	/* Validate the fixed direction before publishing the descriptor. */
+	scoped_guard(spinlock_irqsave, &bchan->vc.lock) {
+		if (bchan->config_initialized &&
+		    direction != bchan->config_direction)
+			tx = NULL;
+		else
+			tx = vchan_tx_prep_locked(&bchan->vc, &async_desc->vd,
+						  flags);
+	}
+	if (!tx)
+		kfree(async_desc);
+
+	return tx;
 }
 
 /**
diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
index abf2ae737c30cb3ef4485cb246868b3dfc305cdf..1423b02c53e37fe4d8099c9bce945c80c7edd70b 100644
--- a/drivers/dma/virt-dma.h
+++ b/drivers/dma/virt-dma.h
@@ -53,15 +53,19 @@ extern dma_cookie_t vchan_tx_submit(struct dma_async_tx_descriptor *);
 extern int vchan_tx_desc_free(struct dma_async_tx_descriptor *);
 
 /**
- * vchan_tx_prep - prepare a descriptor
+ * vchan_tx_prep_locked - prepare a descriptor with the channel lock held
  * @vc: virtual channel allocating this descriptor
  * @vd: virtual descriptor to prepare
  * @tx_flags: flags argument passed in to prepare function
+ *
+ * vc.lock must be held by the caller, allowing state validation and
+ * descriptor publication to share the same critical section.
  */
-static inline struct dma_async_tx_descriptor *vchan_tx_prep(struct virt_dma_chan *vc,
-	struct virt_dma_desc *vd, unsigned long tx_flags)
+static inline struct dma_async_tx_descriptor *
+vchan_tx_prep_locked(struct virt_dma_chan *vc, struct virt_dma_desc *vd,
+		     unsigned long tx_flags)
 {
-	unsigned long flags;
+	lockdep_assert_held(&vc->lock);
 
 	dma_async_tx_descriptor_init(&vd->tx, &vc->chan);
 	vd->tx.flags = tx_flags;
@@ -71,13 +75,31 @@ static inline struct dma_async_tx_descriptor *vchan_tx_prep(struct virt_dma_chan
 	vd->tx_result.result = DMA_TRANS_NOERROR;
 	vd->tx_result.residue = 0;
 
-	spin_lock_irqsave(&vc->lock, flags);
 	list_add_tail(&vd->node, &vc->desc_allocated);
-	spin_unlock_irqrestore(&vc->lock, flags);
 
 	return &vd->tx;
 }
 
+/**
+ * vchan_tx_prep - prepare a descriptor
+ * @vc: virtual channel allocating this descriptor
+ * @vd: virtual descriptor to prepare
+ * @tx_flags: flags argument passed in to prepare function
+ */
+static inline struct dma_async_tx_descriptor *
+vchan_tx_prep(struct virt_dma_chan *vc, struct virt_dma_desc *vd,
+	      unsigned long tx_flags)
+{
+	struct dma_async_tx_descriptor *tx;
+	unsigned long flags;
+
+	spin_lock_irqsave(&vc->lock, flags);
+	tx = vchan_tx_prep_locked(vc, vd, tx_flags);
+	spin_unlock_irqrestore(&vc->lock, flags);
+
+	return tx;
+}
+
 /**
  * vchan_issue_pending - move submitted descriptors to issued list
  * @vc: virtual channel to update
diff --git a/include/linux/dma/qcom_bam_dma.h b/include/linux/dma/qcom_bam_dma.h
index 32a321ca0043e3914aae625113bdcacade3f3f82..9760c20a3a8d6aa8ac84c881811c1aa9045fa6e9 100644
--- a/include/linux/dma/qcom_bam_dma.h
+++ b/include/linux/dma/qcom_bam_dma.h
@@ -6,6 +6,8 @@
 #ifndef _QCOM_BAM_DMA_H
 #define _QCOM_BAM_DMA_H
 
+#include <linux/dmaengine.h>
+
 #include <asm/byteorder.h>
 
 /*
@@ -41,12 +43,22 @@ enum bam_command_type {
  * struct bam_fifo_config - Per-channel descriptor FIFO configuration
  * @desc_fifo_size: FIFO size in bytes, either 512 or 4096. Zero keeps the
  *                 current size. Configure before initializing the channel.
+ * @initialize: enable an idle pipe during configuration, without a data event
+ * @direction: pipe direction when initialize is set; DMA_MEM_TO_DEV or
+ *             DMA_DEV_TO_MEM
+ *
+ * Early initialization requires an allocated, idle channel and sleepable
+ * context. Reconfiguring a pipe for another direction requires releasing it.
  *
  * Pass through dma_slave_config.peripheral_config with peripheral_size set
  * to sizeof(struct bam_fifo_config). The provider consumes it synchronously.
+ * This peripheral-only configuration preserves ordinary slave parameters;
+ * configure those separately without peripheral_config.
  */
 struct bam_fifo_config {
 	u32 desc_fifo_size;
+	bool initialize;
+	enum dma_transfer_direction direction;
 };
 
 /*

-- 
2.43.0

