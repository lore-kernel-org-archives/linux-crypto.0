Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797296529;
	b=NO47N0vuJI+sDNcLXYLRBmehfuafJ1UYJIG1zw1YlK0ydQLzeRRpEqGtkKHgUUr12b4O
	 cH2GRLfZiHIBmY/apPNV5OvXm+5YaCoFLXSn25p2t3y9feg7DQ5PLqLVSAYa97R3keGLq
	 j21BrFPGPIOGcPpB/5jobrSjsETjE7cVG/7s0X9uy3+fdMTUt9H31hsRKramI5Ro3u1zh
	 8JfGh2E1BmyFrEixxTqQJon+Oh1V+qblLV6sJZkN0G5dFos6ncuZ5VWPW46w/BNpZYqA1
	 CfgE1par7vQSW74bo1uJbIdSRjCNrNo6CHNyyhef4YdyMV6ZLL3wtyyXeJpFYUve7Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296529;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J2s25nZpdd1aK7FoFZjWZGd87eIPrsIDLHM7wMHQNw8=;
	b=HItW0Gmd55fREV/xPryAkyeSRJM6iJmt0bXUdnVFHMtkteT+yctSFJOyhqYljS97JRmd
	 SyJRIzQFVqprln01gOIG4dXz+++eN4t5tDBA94/C8D/Zp0IjyqqmGVLZsRlxhH26eXLJI
	 nzYwB6B66/OMfQjOToajw1IHE4sW9eged3d71/nTmBkaWAm3KM7W+y/MsuFVjCP9FeDs3
	 PvObRl6E6vcr9rlWFfw3Gg0o61SuIMbVcETlWbJgoECfARrqNlmbXSEdyKXAKeZCiXd6m
	 V6maCsJ3Uwl7dfp+e7e3lynJ6mPRybJTT0NR9r1Uk4mWqCpOfhLXqvqyFe2BWSx5iAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QiKDCacH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JUVM4KIG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6636606A329
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 01:02:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6636606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QiKDCacH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JUVM4KIG
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6Us72215215
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 01:02:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	J2s25nZpdd1aK7FoFZjWZGd87eIPrsIDLHM7wMHQNw8=; b=QiKDCacHmgaATzGx
	eOUSuZmIS8pKdGILgmg6BJVBYKuQzd4AGwIKCtcH+G693S4PGcCsyuZGb/QLLWed
	JaObjatf5GQO0HTyL7yA3Hk/uiUGNqEz8Y3/giuZONASir8pMk0iVd8NjiVCekHI
	gqP3b6ND0w9SLPzZTtn4djt0kfcoNoMfvk9NY6WytNM4uCzjIinqCxmllg+Fqm6o
	ia6Nc3rerUy1ZAVlnUsA3ZRBrYEVqpRm/ckJmfmBC/SRW9GoE8PYEdeqHRuYNcRk
	W7qzWwGTjX9/o91hOGGx16L80mBc9SfLnZNs+VM1wXsZbvRazJ1y121tcNOPwu14
	+6ANqw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5s8nny-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 01:02:07 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0558afebeso222345b3a.3
        for <linux-crypto@vger.kernel.org>; Mon, 14 Dec 2026 17:02:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797296527; x=1797901327; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J2s25nZpdd1aK7FoFZjWZGd87eIPrsIDLHM7wMHQNw8=;
        b=JUVM4KIGqPunsnFnW7HXQFw5Go2nZ3a6r62xRteR4D04LuQOyAKcJeylPEz/G/Mep9
         bIIZ5ogqHei7xva4gnB5WpvxkpyZxfHPEUibIp+KiHzBQnc+WoNlBFvYfC2tVwvxdQ/x
         dG89R1ijiPwww6gwQRN0uN9Bf9pJvn18r2eUpYdTsP5tf9KnjVjgOnQkpvot8IPRYjSd
         KiaK8FwAA/fn02+jLuEqRYJqFMW9/qVH57ZfnqSG8EoaenEFpLGZleADFVH8O7QyH8NY
         AAJLAX9e27Uv8mu3Tp+U4BXcdgEt5BbTZTLnY9xI/TlBy+hmy8a1vO/8bzmZozaWBJrN
         Aqgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797296527; x=1797901327;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J2s25nZpdd1aK7FoFZjWZGd87eIPrsIDLHM7wMHQNw8=;
        b=fk4iwdKgSdJ0HwcLMajB0egErD+kHT/G6fuCKrf5TZa4GtQBlu+OzpsUXV4h9WHVjj
         RmZEXqSE2Z2irNxE5DxyWNSEX1iMZ8sHf7jqrBN0l13FlkSduHrREb/Gx0YuB2FvXknZ
         aoJP8X+2kkOqa4h2zlne0dlcdmQ1SOemgg+v1/mf/vJ4CKHdtogiI8TRFH47k3Fr2pkv
         zovsOMHvraMA268ZxrtUkN66JN2EtNkkTO2Kv76RqUz2J+tadmcPmsmP2LDXzUvX+EfP
         X3OncVi2HEWIVkw65+/lpjMTrbU4LksiKU3hSNtJVY0V9qdIfh/jP7M646Ua9DvflXzy
         pCfw==
X-Forwarded-Encrypted: i=1; AL+hErGbvgh/zVRbgXbKwUMysMKGvbz2Z/bzfOqL36EevZQztN0KRypMmdFRphUvBuASmtCFvU15boCG5/AHuoE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHbVONXxWxlcHRD9t6Ai0KyFOB80zc1rDukKEGACI37PUFKQ7H
	NSHj8CxCXEFsgxYe7+ucg11X+Ub1hsUWipWKHH5NzaGy5Z34FuyZPUNHpCVaGL5HQDzNfE8/rr6
	RMdu18YLGxD8u3Pe8feOhRU8QvPlraD1Wdrgt2JzBeBstfZZRDnb+g/idSXkhvAWV4e4=
X-Gm-Gg: AZFdTZeLBIlxU3KRNKTS6trcOs7rQGlcASwTVH23wELg/drewkpJWjlLLT8o95Vws9Z
	AaqaugukqdVE0xePYS4N/wu4yFLNYSAElZNmWoh1c7pkokFrkJQUPupCt54dBb6dNY0nJisnIfy
	EslJw6LniaDtY4TZYN25YqJ4T9bqGJZVY/Gwwh1KYceaiKKHT4VQt3+umSEGjMCjXAW8E2t1JVt
	VRFGjGTyl0Sin7iuum7NAMfmDeMNryec2aH8yqXlbiqaG3ZGjji7s0CiHRUCYx1ODqZ7n0epuWR
	FbXBoAlhlgNoZlxjBZMkCzQSieJCQ2JD4afozKHsFCnLeTKRlITdt2hfDQzjAIVprHFQ2nLtrNY
	HZt+bpLUIS0CDCLcSn040yzY84aL5y/2IVCZlD4OJUHLtS9tnmx3SOfOOPkeCGH4TQwk55HikLc
	AWKVhuHw2dRH7VqCYc77cI/52vI9nPgQOpM7fskrp2cDcB3s0+eQ==
X-Received: by 2002:a05:6a00:194b:b0:8dd:38ac:1923 with SMTP id d2e1a72fcca58-8e9e9047b66mr5897670b3a.17.1797296526748;
        Mon, 14 Dec 2026 17:02:06 -0800 (PST)
X-Received: by 2002:a05:6a00:194b:b0:8dd:38ac:1923 with SMTP id d2e1a72fcca58-8e9e9047b66mr5897618b3a.17.1797296526183;
        Mon, 14 Dec 2026 17:02:06 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c94sm89409b3a.15.2026.12.14.17.02.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 17:02:05 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:01:22 +0800
Subject: [PATCH v3 6/9] crypto: qce: Isolate the CCM DMA result buffer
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
Message-Id: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-6-fba1486dbf2c@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797296499; l=1854;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=12JLkasugjW3ZvdWUK29jYF9sMS9myIBe9j+Jkft/0s=;
 b=1jgqrvu5hEYY50DnVfF8azDH6KzIKCCF3UGlZjOC4pPXlM/PkVpxK2avj5ZpV4hIJ4zLA2BES
 /j2UQy0PTC1CxR9FDVnc39dd3uFHVVKjlYsH3A8wQwrJrKJ98T5eLez
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAwMyBTYWx0ZWRfX4qZtKDXA79XE
 yCTVCrGKimwoRw1C6pMWSyoF8joOQb+Xy/ZuvJLCMz0krpS8SoJVSqIo62lh3A6AdEV/nYZek61
 lFCX/L11lZgT+tgefW8oDQ9LW70aI64=
X-Proofpoint-GUID: 09T_SBA9U6CyFpAeKlU5vx7OlKH2jMUa
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b20918f cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=LtSMuhNWEnPKIw7zdikA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: 09T_SBA9U6CyFpAeKlU5vx7OlKH2jMUa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAwMyBTYWx0ZWRfX3PtuCX1BkahA
 tzcounibJqU8aaAQADjL2FM2mg30nWTTk0q9Ny6d2ZrrgMG4ST6ae5Ht1Nb1KfMhRF5edemlbrG
 HLEhWTlr6htwCBfv0zNyWmgUc89tYG2JwbYcKtkUvBr93Y9ApXCQR9m57Z0TEVIxqPNL5tFJ5/Y
 8Eo4DgwB31rcRRsSLmZYVb6Sbjz97j+VBv9DVFs56HTTRSC5I22rqJgNvHnDcWT7oJSEbNfWp4L
 HvrAGyOKTmsSSi+fdiCaG4tme3Hkl4h94S1Fr/BpCCUNLEpR9k5aV+OKSjpoR3oABG1I9IKzvfg
 4qNVDUu8VfVA2oslW9raXPjHEfJP9ffUmqfxHVqGtcbQq9yMjDeJUbP8NonqYFKectWpdAnR6Qd
 YtxHmE5JfpEtTONQj7tUTE136cZCt1pL1GP97FSBYn2Tiq0/UxVeHzwfJON4Npn4gm6rscGkJOa
 FCbh3t1szeH1oo/T7sQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150003

The CCM result buffer is embedded in the request context and can share
cache lines with CPU-written metadata. Updating those fields while the
device owns the DMA result can dirty a shared boundary cache line.
Unmapping the result on a non-coherent system can then write stale CPU
bytes over the authentication tag.

Align the result buffer to CRYPTO_DMA_ALIGN and pad its storage so that
adjacent fields cannot share its cache lines. Keep the programmed DMA
length unchanged: a burst for encryption and authsize for decryption.

The bounded-input candidate reproduced poisoned leading tag bytes on
QCS9100. This isolation change passed all eight full automatic selftests
on clean QCS9100 and Kaanapali builds. Place it before introducing the
new metadata updates after mapping the result.

Link: https://lore.kernel.org/all/sashiko-outbox-259611@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-259665@kernel.org/

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

---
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

