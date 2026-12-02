Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214634;
	b=KnEBWXowBSdiXjmNsCGfE6QT2Ek8wVWqp36DJkvH9VQvp0BnTuX99/bfM0GZJyPDaKHM
	 mamcO+V16BqNBJBELFQM4R1ufPFXwRrE6Ao9rmORKaM/JoDiWCBudyYAIYsmFFQb8vY6E
	 YhLDwIGbxSnTzt0uab7ufciwgpsqmbCuk/2UIcFDuTidnxS28HbUd6Z5eRA1Gf4dwOl9A
	 3NReuqAbvjaK7FIRT1/mwNL5oUWlaJa0X1IreAol3/BLF/ec0YhHUzeOFsvTexZXcenk7
	 dwaNAqLi9/yB3w8Kd4moEPt1N0Lfgjbk3dEBqFB9xKoUQtIaIXEUzpgTkFoXyhDOdpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214634;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uJfVmVUtqs1yTzmqGkS3Me0uW5h6bjAzKdfVauLebpg=;
	b=K+LuDh8tiuQG/pBF8Ow16Sw9WQ8FdTreDUsjDkFh8pHhK6QHW+iPGfZ5oQbrS+F+MWoQ
	 tpCn7gCE1dSdnk2WYHRfRgLa9N8gNG5nlP7NYCbyiQDTZUFNUELEYpd/YVenTIPmlEVm9
	 XUO20gWAG1JxNwsTVrKhJpvtKVY+d1FNhBx8/nOJZqpWHc5FU+eUU7vdwPIj9OBIFAfmn
	 5od1PQ6YEzQBT+JoHEO75GbbUPaW5nIvKpoRJ36Qjl92W75O6u/FUizq5Z3tyjdUasyZ1
	 KmXJlue3DUtEs7Tw196pLyXfXxddezd2JP4RwocnshOZT95QGxm2F0BI4LQLfpWwWLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UL18Xe4M;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="IvQpc/Bz";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD922606A327
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 12:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD922606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UL18Xe4M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IvQpc/Bz
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AmjNO459600
	for <linux-crypto@vger.kernel.org>; Wed, 2 Dec 2026 12:30:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=uJfVmVUtqs1yTzmqGkS3Me0uW5h6bjAzKdf
	VauLebpg=; b=UL18Xe4MfXayiHmMnEvPRplZ+dzVyO6QAhFT55ApKNlX2gJ/7rr
	4NJKkTlQXpMQoLmIFPUdHpvgK46mPWMZj+FeixV2Q3gVy1t1+tGEyPuc9oAujPaB
	ODXPJG5nDwlLYE9OlodH5js18fWmpk6Db2yl7RWv6XYav7ea+dDvMxLyzhzscxQY
	YRwvqL+d4A1iajH6aD2AKCA+fkhDU2WR2K47A2O43gatOH1qVqbHXt7RCIbvBXYU
	QH2/PILfbVR+PNDIpfGKIX+YRSJggRPmVYGqy+z2RSbZ2YtrD4Eks8cSZaG7LF/r
	C6+BVrlj7PTILr0L8XfpaaR3Pg8Qm0lCyWg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwjrc3t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 12:30:33 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3aed37745bcso10554900a91.1
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 04:30:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796214632; x=1796819432; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uJfVmVUtqs1yTzmqGkS3Me0uW5h6bjAzKdfVauLebpg=;
        b=IvQpc/BzFgwuteWp8VKEbz+yk7ZsSk+qp8d9muXWUrH431x67QbM3HKuFTvDeOUMox
         fEUycHnvJSWAhJBoa3PIwpTnbFs5g3Qwjia+FXsoVwJTh7twFrWmtMzl2/t9MFSdFYqP
         cTi2t6f8/NHac/4PG4CWnTT1UkcDDcC5Keh57dVc/2ve1qtJGFhX1x1X1qyPtw+djGni
         fLAgYXneyg/FtXDEhtQe/NIoI4nEsslINPmHWdA1++z4NVpBH0V5QVC+oM7O6ca9ZvTI
         UuvD1ncKBsJn9aPYkaS8JE8AfefghMuS7yRZUp+lSe86326FW7FKA62nNtBttO1m6Dcm
         zT7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214632; x=1796819432;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uJfVmVUtqs1yTzmqGkS3Me0uW5h6bjAzKdfVauLebpg=;
        b=Rd8Q7ffMQF4kwZgKamiwBUFGUYkIIxI28FNUMv4/f1fft59T/4r982rAUn9OmHG2WU
         4MUVNjvCUhjE10TlA41O6h8NceaDS23I/TGka4FeOtTtISFncPzFCq8bIlq7XhWDp6t1
         6SWyTBl/pl50gobLvbOtdUmu6JBRalNuzTX+F0Oq5tK+CArukF1fS3PAVSq0jK4dPMoF
         QWNcKoriRdMu4KkqK8T1p/VO8JnkAyTlgbWmrHsmjdeX/kXXyrdOLeYPbQQwxi3ZAUVZ
         SLvcPl5/kuONmxhJXh1mlf29CiwYstWMaeuZUKaKSuDdWlfu6kjL5gRtOlW2sSOvCjMp
         R/UQ==
X-Forwarded-Encrypted: i=1; AL+hErFX0hpSHALdekJd4EZWOir+0ilnbGjq50geVEIeLFYaqfKBHUAX8SLNjC2LH+rcl8lrqxWlN667MZNUJM0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+63TbfmQAX7dk2SwVHzkz+pFFOrzuSgK+kuc2pghF759YG+Xbo
	G8PmPsrn1upJ4JsX3JgvGA2aV+mfn6h00lMzKrKbkCKtKB8i7qNYNw1ytMyhUL9uKCoVOITvl2B
	hhkcighXf4+f7xo3pu3A0E1gJM765+RRxGjH+r2U8oaSiYyanrb9OkgN4S2Q0OPYDjrY=
X-Gm-Gg: AZFdTZco/UK5M/pZrTPR3Xqogaar2EuFQvYSGhj7fxv0OLFBdcuEtRdkuahQY63fQ3L
	5lo7yEHtuZhsZEiGaKOfXlOtfVmFJeMTZJMjIIJC3Rkg+lkgiTN3SqBYQDD0mvBQbN/PUZvOyZt
	+8hRMm6bjQVjgDMAjP0PhPRj6EUQCQforkvgJ9wDqNg8DOdOYg/8pdR05twKLAVHkii0+3Kv00b
	rMYr8v3x7ixtZgp/2yQRyMYxCfNk4yT3pA6TzvNWLgOp3DcAkSw0e5KEPBHbQ8rA0EpROTjRLY4
	uVX1bbsXLLnFMeBnNXtUseXAssT7mIgzlFqky2/jXREwq9Ec5hzmUYHxdbjMXsm0veAdPgf9VaM
	Kh9PSQ4jN2vTS1+7WmJcO5aeJOjgjt/Q/0LebmN46jBS4nugnZ6P05+GYEvXc2Sr9uqthKBKQFD
	gGWWUNuuK3HnMAWWhBkW7pO0mpDZbJwc8+4o+q54Y7EYU6l/fp+uBT6g0=
X-Received: by 2002:a17:90b:5350:b0:3b3:b414:9aaf with SMTP id 98e67ed59e1d1-3b41c93b4admr26235011a91.27.1796214632199;
        Wed, 02 Dec 2026 04:30:32 -0800 (PST)
X-Received: by 2002:a17:90b:5350:b0:3b3:b414:9aaf with SMTP id 98e67ed59e1d1-3b41c93b4admr26234986a91.27.1796214631541;
        Wed, 02 Dec 2026 04:30:31 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ecb486sm65451176a91.16.2026.12.02.04.30.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:30:31 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: [PATCH v2] dt-bindings: crypto: qcom,prng: Document Seca TRNG
Date: Wed,  2 Dec 2026 18:00:26 +0530
Message-ID: <07d2545b5bb6bc292ea394e1683ab3c5b757fe94.1796214626.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-ORIG-GUID: wyEg5O3IhO29p22V6ppXD1jbsYVmaD31
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OSBTYWx0ZWRfX0l3kAPKMC+oa
 sxvxTXwMVTJaeVfTv5eKDa1nhjYst6bDkviKH2IdNFMnnt4XxtzwSsTaYaTbEBa+yoyU5bHDa5h
 daQLgKR6WlMMLNYuT4QrHFV6DwGLzK0=
X-Proofpoint-GUID: wyEg5O3IhO29p22V6ppXD1jbsYVmaD31
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b100f69 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lHObh2IfMKzVuqTG74EA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OSBTYWx0ZWRfX0CkYk6YQIJBx
 WJwSp4m2R9cfoZycqkuFUQKkToWWRL1RgKJsjvsKuZVvEDS5qnjaNnnU4AKIksKBx4WlXHZp5g8
 w06JxnmgqZQqoLyO4pg02FfRhaFDk3UU5rLrNQJgZzWYwymiIC7EuOVJcu+zdyEliWk6E1cxyve
 EAJPkhaMUNFH0WY+v8kSA3BEDIpQIYCr1ctQeWY/iKTAVD9puEAIV/0pCfTzNWyc7dJ8zBg03w4
 lWV2HG9EPgBjAzivfMsxEUpNmPsZ+JdrNCzBiEyhszEJaq3G1gr7Cr1P/w3MGFq4HTsam1pHZjf
 V8TVRX8eWETXx5y4ip0yC1E0osYcnGXOhdbuEa9kNWiNJ68r2HUjePYSun0i071bQt41uHeQMCE
 sbyQsGFqf3+98YGChcTetSEelWeyuzu/wNrNa5mhBwz29ip9WMdRYLKxl+VH9ASkilrB4S753xL
 3dB1cX0KaFksvSIiNDg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020049

Add qcom,seca-trng compatible string for the True Random Number
Generator on the Qualcomm Seca SoC.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC.

The Seca SoC device tree using this compatible will be posted
separately, once the bindings are in place.

Changes in v2:
- No changes, resent with the regrouped postings

v1: https://lore.kernel.org/r/b13bc8fa6aac6e9164ce9ad0ab202d0df491331f.1795517666.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.
---
 Documentation/devicetree/bindings/crypto/qcom,prng.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/crypto/qcom,prng.yaml b/Documentation/devicetree/bindings/crypto/qcom,prng.yaml
index de323969fe64..cec847c52f8e 100644
--- a/Documentation/devicetree/bindings/crypto/qcom,prng.yaml
+++ b/Documentation/devicetree/bindings/crypto/qcom,prng.yaml
@@ -31,6 +31,7 @@ properties:
               - qcom,sa8255p-trng
               - qcom,sa8775p-trng
               - qcom,sc7280-trng
+              - qcom,seca-trng
               - qcom,shikra-trng
               - qcom,sm8450-trng
               - qcom,sm8550-trng

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

