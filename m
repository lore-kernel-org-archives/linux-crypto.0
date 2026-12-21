Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854813;
	b=T6GxFFViQoE2iL9BFWMCrUzfvulSUKtU6xAH8pGO8G6Z3eEzxz+Z4FQ7rvWEPobsoMP4
	 xuOvuR1rMuO0JsmcWjGkqDnItIT/R0Msm2G8pU5jI9NBmeF0Cw4JuVZtf6NrMdysQ024/
	 m0DPWVaFCjTzeDmR/ERkIUG1l0Oqyl2bqrADH9ngU3/dcSNRdOs56n8LoNwbYy+z/ewvD
	 PV7IQwQFNhwJ/AOn0MGdqx4TOAf3LaQEXJ4B0OjZO3OyD0xUh6XPSe30tSX4Y7MbMKpXi
	 aB6+3CBiTIgZH0matgwZksRCZ4aikz5bRp6mbsTP0/etSb1LMIzU1D7XPz1eYOTx8Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854813;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=obUdHj+ulepqDsLcUjiCrIEQZCF25ks7MXwnHSUJ+DU=;
	b=AOtVIRwYEFQo3lBtC5v0AMNTTd+voLcvQkEGW7+Ny5MpnP6gBxag6aZb9EJMKK3WBCxS
	 voVbN/XtctCqFTTYR+Neqgk2bivDt4VWnj+PcGATyvZ2R+24u4ZUWjIrRi0Y6tstdaXR0
	 B9OXfQybBT0b19+DO5R3w3qJE+VSUKSku19KFxLQSf/xQO2maOjz0ysDr/kzEwMyxRv9D
	 yDcqNToKQ181v3lxDwIobuCQwNW1c5VIUi1ZUk3SIQALs0xYeWZAQLkTMo0yRqMElxqFg
	 9ggLKFWkSUCIqj7rU35RKISDXQhFREUdlsbPgZmuWYKdRK/Ih2eKk6sx6TxSlguh5Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bGmD5oI6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OOo+7GLX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A34606A31A
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 12:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78A34606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bGmD5oI6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OOo+7GLX
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV5Nv3247630
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 12:06:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=obUdHj+ulepqDsLcUjiCrI
	EQZCF25ks7MXwnHSUJ+DU=; b=bGmD5oI6p+ugvZDEJvpbw1cdMrBhBWsqnWHNPY
	/1emf+G2qyVZk42ubPvq44fDTA2MafselYC8Aqvn615rm5VHpJVEq/fGjbuh1TGv
	c5p1d4+egzMXQERdKBOHgD+T/efw+rV3xcNbeM/04Kq3/dgZm5Y/0MKoF7FbmgOR
	PRjGsZ9Q0YQkMh9HRhAFCVTJP+90Jl3XtWDbGMOG104zu31nS/0Cfbf1jvtVOoVC
	Ln77hPOnqinnN5/+L5NvLT14GapYPvYbVqiotlnWxjP8On3A5tft3WpKsrYegtk8
	11UE4NL8wVkxPPAlu83PI1mVciZDzWaqJNgAWi0XAnYHjXTw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1894mr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 12:06:52 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e2c860dbd2so16895b3a.1
        for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 04:06:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797854812; x=1798459612; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=obUdHj+ulepqDsLcUjiCrIEQZCF25ks7MXwnHSUJ+DU=;
        b=OOo+7GLXICUeM2EKX1l8SUt/6YdfVKpashvrYYKoQIFEXaBay7VNqIeHqHTO9lN3kB
         LfROpix3aOO4Jht+lZb4pz/TzJo7loji6sIKHZDv+OnzUc288OfGjryDJU2UH3eAFf1D
         Vk1SYmWy1kK4AfKLBjVDIZU0apKQWNZpuEQe1aQqph9GMbf7cOCOm8DIOc6eyRbd01c0
         0w31lBi9HDW2eLzUnx9gUJVH8rhZlx59Cj12N/YE5GOBj+hh2Jk69wNFfnIt0WYtrGrB
         1s1AOj2IARiT6ylbjEcRnQez4cUHpIV9hCdBMN4TK5OyuwmtHmoIGted0Aw8lf9jTyLz
         LPcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854812; x=1798459612;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=obUdHj+ulepqDsLcUjiCrIEQZCF25ks7MXwnHSUJ+DU=;
        b=yzaiiZK+9Tb58yeFe0eLqt4AHbJMdRq+nXzauYgw9YlEh/DLH0oxmUOsRkB2BPVBml
         erq8i8Csl7NV1CUt9hnQ7B4TFwFgetO6wr030ngC/SGqwho2o91r9rCh6TxnEbJoeYCH
         XoS3dRb0lpTrU/6J6x4WIkB3G96rTZv/ukmV2N2nerMaZpYsFrhLgI5HrG+WmKUPZhjx
         BqbLaq6ai60hDZCI/p2ZVMwavzeOo+5Tu//UXGv452SeOuG1CmaBuQnc4qKovHqA9SpE
         HDWByk9Wnw/YtsMM+StXtNtFpU26MJJ8A5H0xB+2AY6EwRxQBPKdPXWkaVWKp8/s8OHH
         HtSQ==
X-Forwarded-Encrypted: i=1; AL+hErHA/e61v3F+GDfEM1lS9K5kGKV4YZeFH7wCtmzF3fOy9NOZcWuJHMgiYRoxK2rX/giwyWWpJtWfEQjOl/w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYcHhUaqSB8Zt/+Fbhcb/B9oIX0eY6/WOC0SLWCR61hwihEbok
	yv51OEAFpGtET6mcRzEUoq+SZ0TIsEH1Ye9UK6j3vZZtznNpppHmpcWLt3q2AtolDCmmchIl55U
	8/0YbJC01MJXZ9dkPsCQmUtbsNGG4ImpSYVqVfHNkfrLLJzv2GcV2Oq29LqLdBOnEFeA=
X-Gm-Gg: AZFdTZf+6OEoyqaMOu0i+y+Qja43xB+4yus35gOxKdCBNQb9k0rqnBgshmZ8vHw7Ho0
	USIStCP9qhHaLk5zF9hiWZB8DXBcLuVmnE1plYqTBCcetkz2/euK6w58uWwkr3eAm9XLOd+GrB1
	qEAxqy4HA9RIYL6eGJ8VG6QHCGW8RPMyP/sLwHsnF90vaZ6S9LsBbigdutf/sJJbdfFHcmgMGMc
	LJxN0/7qSdqCQRD52E/vDS1IaOWePiPByQzlyCrA+M/K3JAQR97aHIRbtqSbtDOhuzg0oVblGTK
	h8GTk3orC6fDrAtPRW9njvg5wXJ1tFjtOCb8+ailZrPugLLum9O1cdkD2f2cyTCvcv2GENngcLd
	z+ZMwZhoCl0kjtdE2j9Y5FlXSWeGBeqsuOu+DloHm3EqfclX8RawNlBq2wuRd9MAg/cM5eQWsJ1
	8V2XAYKwMbQ7XW0bVgpU8c3yr+47s0D6A4tYd6gFEb/WUTvhERMYrqV70r
X-Received: by 2002:a17:902:ce8f:b0:2f1:185d:b2b3 with SMTP id d9443c01a7336-2f58089194fmr50551915ad.15.1797854811725;
        Mon, 21 Dec 2026 04:06:51 -0800 (PST)
X-Received: by 2002:a17:902:ce8f:b0:2f1:185d:b2b3 with SMTP id d9443c01a7336-2f58089194fmr50551725ad.15.1797854811057;
        Mon, 21 Dec 2026 04:06:51 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52a056sm44711935ad.69.2026.12.21.04.06.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:06:50 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Subject: [PATCH v4 0/9] crypto: qce: Fix DMA bounds and Crypto6 startup
Date: Mon, 21 Dec 2026 20:06:25 +0800
Message-Id: <20261221-codex-qce-dma-bounds-upstream-20261201-v4-0-86b03b18ed33@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAEIWKWsC/5XQwW7DIAwG4Fepch6dMQRCT3uPaQcwZom0Nm1Io
 05V330kraZO2qTugmSEP/z7XGUeOs7VZnWuBp663PW7UuinVUWt372z6GKpKwQ0EkEK6iOfxIF
 YxK0XoT/uYhbHfR4H9lvx/Szo2rgarCVDVcH2A6futHz0+lbq4DOLMPgdtTO/qM+zmvkjjZxHU
 ToGPmQxqZsq9Q0q18cy6HjVrhT12203blbBseEatanJGStDAjBKatDSu9SkWKO1yQW5UH6ktuT
 brKzyaBE1JQxaM/iIAb2HJhFgQqe8Sg1H/tmltIvOBXJEVlMTfG3BAUBKmKKCWOKDjjJUc+C2y
 2M/fC6LnuQy+H93OkkBgmQdQZb1BuKXPuf14eg/5vTrciw/TXinS3hYx6IDKMlGeVf4P3R1r9c
 P66roKXipGxNDwt/0y+XyBaoV8UeQAgAA
X-Change-ID: 20261201-codex-qce-dma-bounds-upstream-20261201-b45695077c6c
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797854805; l=6869;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=P/Sq88suqrJyxOz2PLHWpGqmirgEFedVe5c5Hk5FO3M=;
 b=iReEYMq6gPEuXGFIsfKe6EKVXA3YXeGuKw3tlycNRX39ZLwVZtX5yjc0rIwXzGIXNAiXQZtYX
 RaUTvo9GKEmDxyFMcy8XVrzI3YN9OKD8RbnjKEtrhi/G6T56Mg3sZXz
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-GUID: 5Fdb--R1V4JWvRTOAFEcTpVA7VrKPhkK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX8ENoysI2SKln
 oThNiuhfvX78hU/c5jHsVcdxJ6nbY38NegkDvifChUz32ZAe5s+zR3mBOalsKXfbE6E9hkaNA9G
 ZkeI5zxzQj0aucE3KZE2YPGfEBS33pI=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b29165c cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=0cm6VicBle2W8RttxugA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: 5Fdb--R1V4JWvRTOAFEcTpVA7VrKPhkK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX4EwFbLn5Jqkh
 /hohLeT78mmKqs58O6kDPvBJA0eeWrNcy6mxxKyl/av9MVKU9qX66E7/3ru++y1Pouo4OQxZxNQ
 nT40PMg3EPrvScuCJIOAL+diuhvgmQ6CSs69bm6QMJtKecIe5rjwubrM1vjoHzUeGM1/E0USVwW
 KYejM6qqHr2tx6Fq9wAgRuVWscjWUmxBqNG/c8UQQ66kf/AA9Uf4tXBISTTIxfbNpz24QeeUcIe
 GT9ottp7cgFskoad76Lo0mcV9+qlJFuNg8Nkc3JryuTy0h1z7uGkwLsi4dJVa79IXLDZKW4oCfu
 w64CKC4z8wPuiVbyE4jGkoC9Xz+ngAM6zJpTtZUoE6JOiA8Z2abjMZU1ucwx0+Yra1s/IIsRh6j
 xkvx9yjBKs869uYjDtgY5L7zk+ZPHIUpqjIj6pcFO8X3EqZk3XSVHFu99NNCZDiuzMZR6mJAzfm
 CO81SHJH3wfoB4G24Qw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210030

QCE can send more bytes to BAM than the programmed input segment consumes,
or request more CCM decrypt output than the engine produces. QCE 6.0.0
also needs 4 KiB descriptor FIFOs and initialized pipes before the crypto
configuration and BAM data event.

This revision retains the nine fixes from v3 and addresses the new review
comments. The complete v4 candidate also passes all eight automatic full QCE
selftests on Kaanapali MTP.

Base and prerequisites
----------------------

Base: next-20261211, b9e6e52465c9671bf006314041a9f8fd5277f9b1.
Keep the tested base unchanged to isolate the review-driven changes.

Apply these two patches from Bartosz Golaszewski's QCE v15 series first:
  crypto: qce - keep the device resumed until the request completes
  crypto: qce - split the crypto driver into core and crypto parts

https://lore.kernel.org/all/20261207-qce-fix-self-tests-v15-1-3724c40c8844@oss.qualcomm.com/
https://lore.kernel.org/all/20261207-qce-fix-self-tests-v15-2-3724c40c8844@oss.qualcomm.com/

Their parent-removal lifetime review remains in the prerequisite thread.

Changes in v4
-------------

- Rewrite the FIFO description around the hardware limit and failure.
- Validate the BAM direction and publish the descriptor in one critical
  section using vchan_tx_prep_locked(). Remove post-publication access
  and the second lock acquisition. Reset paused with the hardware pipe.
- Explain the peripheral-only slave-configuration contract in the
  permanent BAM commit description, including FIFO-only requests.
- Flush QCE writes through the read-only version register before issuing
  Crypto6 data DMA. This series retains the existing Crypto5 ordering.
- Keep active ahash input in reqctx instead of modifying caller fields.
  Remove the restore_req callback and duplicated restoration code.
- Use nonblocking temporary SG allocation in the request paths instead
  of deriving sleepability from another queued request's flags.
- Borrow an exact-length AEAD source list; allocate a bounded table only
  when truncation is required. Preserve mapping and storage ownership.
- Correct the CCM isolation description at its position in the series:
  storage alignment does not change DMA lengths. The following CCM
  output-length patch supplies the direction-specific lengths.
- Add Fixes for the original unisolated CCM DMA buffer.

QCE already prepares and submits software descriptors; BAM initializes
the first pipe when issue_pending() runs. The optional initialization
configuration separates pipe enable from that data event. This still
needs coordination with the DMAengine maintainers.

Testing and limits
------------------

The candidate passed an ARM64 W=1 build of QCE, BAM and QCE core without
compiler warnings or errors. Tests of the actual helper code with mocked
kernel interfaces passed ahash update/final/digest caller preservation,
input bounds, allocation failure, AEAD borrowing and ownership, and the
Crypto5/Crypto6 start and readback sequence.

The complete v4 candidate passed all eight automatic full QCE selftests
on Kaanapali MTP (QCE 6.0.0), with notests=N, noslowtests=N,
fuzz_iterations=100 and aes_sw_max_len=512. The tested kernel was:

  7.4.0-rc6-next-20261211-qce-v4-gb9e6e52465c9-dirty

CBC, CTR and XTS AES, SHA256, HMAC-SHA256, authenc(HMAC-SHA256,CBC-AES),
CCM AES and RFC4309 CCM AES all reported selftest=passed for their QCE
drivers. Validation used automatic registration, without reloading the
driver, disabling tests or changing the software-fallback threshold.
The collector also checked the image and SoC markers and rejected QCE
selftest errors or Crypto BAM SMMU faults in the captured kernel log.

On QCS9100 Ride SX (SA8775P, QCE 5.6.3), v4 plus a local patch to
select the Crypto6 startup sequence on Crypto5 passed all eight
automatic full QCE selftests. The boot log confirmed
version=5.6.3 config_before_dma=1. The sequence enables the BAM pipes,
programs QCE, reads back the QCE version register, then issues data
DMA. This result covers the QCE 5.6.3 implementation on that board.

The v3 series also passed QCE selftests on Hawi.

Nonblocking SG allocation addresses the new allocation-context issue.
It does not establish that the existing mutex/runtime-PM queue path is
safe for arbitrary atomic callers. That broader dispatch contract and
the prerequisite's removal lifetime remain separate review topics.

Sparse is unavailable on the build host. No DT bindings are changed.

Previous versions
-----------------

v3:
https://lore.kernel.org/all/20261215-codex-qce-dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com/
v2:
https://lore.kernel.org/all/20261210-codex-qce-dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com/
v1:
https://lore.kernel.org/all/20261201-codex-qce-dma-bounds-upstream-20261201-v1-0-c15d01b45bce@oss.qualcomm.com/

OpenAI Codex assisted with the review-driven implementation, test models
and message preparation. The requests were to address the published
comments while preserving the tested Kaanapali behavior.

---
Wenjia Zhang (9):
      crypto: qce: Limit QCE 6.0.0 BAM FIFOs to 4 KiB
      crypto: qce: Bound hash input DMA to the current segment
      dmaengine: qcom: bam: Initialize idle pipes from slave config
      crypto: qce: Configure Crypto6 before issuing data DMA
      crypto: qce: Derive input prefixes from shared DMA mappings
      crypto: qce: Isolate the CCM DMA result buffer
      crypto: qce: Bound AEAD input DMA to the programmed segment
      crypto: qce: Size CCM decrypt output DMA for the tag length
      crypto: qce: Bound skcipher input DMA to cryptlen

 drivers/crypto/qce/aead.c        | 194 ++++++++++++++++++++++++++++-----------
 drivers/crypto/qce/aead.h        |   6 +-
 drivers/crypto/qce/cipher.h      |   5 +-
 drivers/crypto/qce/common.c      |   6 +-
 drivers/crypto/qce/core.c        |  38 ++++++++
 drivers/crypto/qce/core.h        |   5 +
 drivers/crypto/qce/dma.c         | 107 ++++++++++++++++++++-
 drivers/crypto/qce/dma.h         |   5 +
 drivers/crypto/qce/sha.c         | 114 +++++++++++++++--------
 drivers/crypto/qce/sha.h         |  13 ++-
 drivers/crypto/qce/skcipher.c    |  75 ++++++++++++---
 drivers/dma/qcom/bam_dma.c       | 158 ++++++++++++++++++++++++++-----
 drivers/dma/virt-dma.h           |  34 +++++--
 include/linux/dma/qcom_bam_dma.h |  24 +++++
 14 files changed, 632 insertions(+), 152 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261201-codex-qce-dma-bounds-upstream-20261201-b45695077c6c
prerequisite-patch-id: 73a27224cf2b44e0ad2b2aa08fc02f293a3f8ede
prerequisite-patch-id: 349d99bc9cc74c8ba5709000ff2fd30d50704d1b

Best regards,
-- 
Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

