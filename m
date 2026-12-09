Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841612;
	b=jfZ+7ZS1qUqcwJ6zW2W/o4er4+c5s9w7QxeetT6WcMWp7RRSowkMRAhRaT4SB+NUAxl0
	 m6hj8xZZn86Ogb/ipgkSGJ5HgKZ7p5gZfH1+AfOdS+h07RAIsUe6+MYZ9aCpvcuHQuTU6
	 vaQ9sDNbysJqbQd3vFhVYfT924de/WZIkRnGk9egZgQDcMayaRmAX73T8C+WBQitKHvfT
	 XZTVZ67RdxfbksntagwXVXs6EKQPOqFnbrVnN5qZcTJk2Ht0nfC/agJeFEFeX5GDqmMEG
	 xdgksBZhoP+/m/4tZNnEimSSCiUv5ii0PZPJmHYgbRPJ+M6HoNJ5jm9QsIwLN8SsQbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841612;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yHbLjkSKvgtFOVyIGWuTBynunZb3eK0rCj1FqIZPOhw=;
	b=TL7KlrctOHz0QkNK136yk8gqSL30f6/iAlBX4SWiRzMHmW2WAbQ4JUaNQPqDbcQTsEH3
	 ZeO2fOY7erMHw3dsiNLfVlMws/RFrtVViIxuPAPW5ehycNu24ib8aLVhkgyPgzLqK/k4D
	 cpu4lIawbVEQEzyqGtlauq6hnLLqJdrCqGHxDtf/J/HxPdHqgieSnb4OuSmfOx7D7Sj/W
	 87FqzWrNXSqZNgMjArxuyld3snoKMUfVJyyFraeJ0Gc4iET38mjfSAM6JQhxPJt3wZYQF
	 EYM0e2PIu9+TtotacMMslhxweEZoEQVuv70uKNoBIFCzwFLj+FS+nPd4ERmJzF1zsMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a3EWEw5l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aGBjl6v8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF47606A33F
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 18:40:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAF47606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a3EWEw5l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aGBjl6v8
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FskMN2118830
	for <linux-crypto@vger.kernel.org>; Wed, 9 Dec 2026 18:40:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=yHbLjkSKvgtFOVyIGWuTBy
	nunZb3eK0rCj1FqIZPOhw=; b=a3EWEw5leY+rRpvwM0SowuUZ3vDGmIBFc9gegR
	JKZmbQnQ3c+RHvI6ROX7gVejtMqGRgR+izEjd+CbqSD+RN6UNW2T7mBLbDQEmgK2
	V/0pJqGVUW55UXn8BbGCbrsPW8nQdFqnyvPST0fc8Oh+kULMcrHkOKdCeyf9NicI
	FYxAfGNoQnSQvrcLNRxyuAndPhQ5jDMMlSoqpoPrgxj8+RYKawWI96j6FP588k56
	YEqxk1F6NQuZFEIHAE7V0ypONLrZyLft4UFAFIOJIaX8c7UCL36zhRA7BgOVi2B6
	A/5PIpxMCClzE4nQ1OnSyCpczjgNM2CIGoTtLCxy23Yd8a2w==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8muh7sh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 18:40:09 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce14038fce3so764704a12.3
        for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 10:40:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796841608; x=1797446408; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yHbLjkSKvgtFOVyIGWuTBynunZb3eK0rCj1FqIZPOhw=;
        b=aGBjl6v8bQqu0p3P0ATQkRwg9XSM3yIij1xNKSDphJ+sdzx26r0eygL6lXcMD4xMI8
         LqGcW+b2S3/UUokYiTnWmI70VH7j8WliFHb+dOufWPj2jBc9tnK6T1TrNa0s4jeVzKUQ
         F39kAY2Trj3M+UvxJ5TULfeg5VrogihEh3WHmIvXhfZgWsJeK//OPwpKpZ9F/FE9eiFG
         PjWnFHcQt/YgZuR8t3StkkAEzjvR7A8rh5Jz3f5DgsEQcAM9cxeFHuah9Ph3EUA2jBA2
         +wSXnlWFcviaeDd3Q45vqfX05FlJkEeHb+ueqhU/MrYP+tW1RQiCcldRPvGnSDvO2aAc
         F0Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841608; x=1797446408;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yHbLjkSKvgtFOVyIGWuTBynunZb3eK0rCj1FqIZPOhw=;
        b=Z67AxHV/ZroiqZEpx1w83nLMJfiizkn4y9a3g4sCk5t3UGnqhDJC3hBCxrfVm55cKR
         ERQHV5IEH/1QFWSWM+oA++Zd3N4sxFoBwQjrBjFN0BZTFFVlcBi8cReOzmS5+EOGT9h8
         6CD1v8CZAjRVKguyZQS4sS6rRWMNh+QY4k+TqL+ZmqyIFj956EM1ZhWAiwfd76A1sOeb
         1XlIAKu48TVu9zrgcguR7Wu6WZhxcvMn2Eoa83MKImXp7Nw/V3jShjqJv8CyOThNsadk
         sxaxg8BNTnl9Fv3fd8e4cu4ru/pU+Vbo3noAVE5eEvq5IQbAgFYyCDgXwvpduFsWMKVx
         X5Fg==
X-Forwarded-Encrypted: i=1; AL+hErFi/11GwBB3TLKafj2xHJt+V+2WwVJHtxZ/GJqha4oxjiBNYfZUVLxuE9/Gl5reGToImq3t/wevJtlzZX0=@vger.kernel.org
X-Gm-Message-State: APuU4Z81LIgUirjiVPBo2mWfAJs4toMsZszF8/LMZJLgq0OuleGnoTKQ
	Gbu/N77Be0FiAO50efGh0rrblaBOghfV7PIdaWZIn/dfJTj0XUo6G+HLtiRZ0AuDVURDf11HEfr
	jJ1j9OU13eZ4HsYn3rrTZ1o31x92mc1rsF8QDpHKXBP1bZHEC2BCQbgUSx+2R36Vwbvg=
X-Gm-Gg: AZFdTZeE/hWwhRdCg54zdJd5wyDsRGKsHYWvlwCh4IKB0qR21PW4W/aywQ9TUfjcZaC
	r4jjDUAkfCiPDI7PwqqoqsgunPSFm9xyM0eAe1BchkGOXRn1iIUrfCT/vhzkpMsIQef6gSxTGwa
	HYOwBVKl4Zuyt7X9Ad3+dgsWigGRrDIBvm6llML+AJUU9DpwdFH4QFS/VRVP8e4rcabctsdKFtZ
	l+j5AbPTIPKFxi2diYOePNJ2eGM5tdwwTG/8SPQjWP3ak7WgiRUGEufx9Hsjh8LoiZnO3hCXwD1
	8L+OES92fi298csBzJ88LLcJBXUFMjyCJhr4eyWonb91SfAyPXgqYT9g9QU0HZfqf1ycLoBZWn6
	BJWyoJKqQj9W1ZX13YMO986roQYx2aujpF/fHp54xhSGlC8CkFhUFaQ7FQkpDLKmaULeSA5+QIc
	/g3r1o4otFMVLm40YjHAO+U3Zm7m6a32dxAtbV2E8K7pBzfA==
X-Received: by 2002:a05:6a21:8cca:b0:41c:1a22:6b65 with SMTP id adf61e73a8af0-41c5bad339fmr4022768637.66.1796841608284;
        Wed, 09 Dec 2026 10:40:08 -0800 (PST)
X-Received: by 2002:a05:6a21:8cca:b0:41c:1a22:6b65 with SMTP id adf61e73a8af0-41c5bad339fmr4022737637.66.1796841607769;
        Wed, 09 Dec 2026 10:40:07 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcd79224sm2299191b3a.56.2026.12.09.10.40.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:40:07 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Subject: [PATCH v2 0/8] crypto: qce: Fix DMA bounds and Crypto6 startup
Date: Thu, 10 Dec 2026 02:39:28 +0800
Message-Id: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAGKgGWsC/5WQzW7DIBCEX8XiXFLA+Iec+h5VDrC71JZiOwHbS
 hXl3bt2oko99oI0wH6zM3eRKfWUxbG4i0Rrn/tpZGHeCgGdH79I9shaGGVqbZSWMCHd5BVI4uB
 lmJYRs1wueU7kB/n7LdiqdpVqGqhBMOySKPa33ejzxDr4TDIkP0K34Xfq+0bNdI4z5VnyRKJrl
 quuXlitXiS+X3jT+Yl7smAahn4+FmzKxi5gG0rtTE3GITlLwRJ6jDZGE3RdlTvKz9BxwGPRlN4
 0xljgV2tJeTTBeK/aCMpE40pfxpaQ/k6V1qFzARxAY6ENvmqUU0qxR8RSIedXFnUQW+Kuz/OUv
 vemV70v/t9SVy2VBF2h0txvAPqYcj5cF3/e0h/4EKfH4/EDcuwystUBAAA=
X-Change-ID: 20261201-codex-qce-dma-bounds-upstream-20261201-b45695077c6c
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796841602; l=5800;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=kXmiG0anp9aH6t9l7be+NOOqfPIDlOHMAgmq2anvdsw=;
 b=MKhAoZd3Bgbk+UxlCm5P3tzigCTYLZerLUb5hHOIyImqnbSGQFwL4+zed4aHi7Zt+cBL53M7r
 3aiYvpOLuE0BK2n6EbwckrRlmSOTcCz33dFFaTRUT+sptEpdMVVX3KK
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b19a089 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=9M5ubOPrapZPlGKgbJUA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: iVXmEKNsaHeky5BklqEqBE-ZlOFphHH7
X-Proofpoint-ORIG-GUID: iVXmEKNsaHeky5BklqEqBE-ZlOFphHH7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfX5ha05cI/hE4J
 v69n18hs41jOyx2vnevqt5izYFjsPveJZoIcS12JCoeY3/cgGBLqLCY0RaaV9xEmtwWNNLE7+rx
 B15ofa2URfv9gY0QQ7ExZABEh7xX5bk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfX1qddMZhkfBnC
 2HBoFZIX5v0PLcwurAp+O6vnolKJ8jmkNLqF45b2W6yaxfK5LwKGhVJmClCL/aihPEOa+AvZ2N9
 6m//OHJkbon0clh6uKU9Dm5KNcH/d6S1svmH8jb/MfhWvNzCS8eJCAW+tdIK4DKPrz9CXKEm2/v
 gcRRNZRvnBm06SbNTcbM7jYexsfmKst1TTRQgV7u8xbqfl8ON4n5EBn7cZe8edeXlxjSKyjJxZu
 nrQ1n6D2A876NIYXlc1bM9rl6Ug/eb99Xpm2U0qARyhJ7wyt6LSTDBZcvraDX+IMj1GuWywgy+a
 clFmpi+TTcWqkNGkd4Go/ZE8DvaLi9vNWipsT0uBM8XQpHwvGRE19is3mjzBxZ+jPbW2/XASV1A
 xhD6qiIccGKEtc7Gm8eVyShui6d05ZwbUiNsWGGGYsIeltK4gqzZn7ToVNfd2/Ia9YGWoYF85H7
 bXjLLfw2HJ4vXgdzs9A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 malwarescore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090070

QCE can submit more input bytes to BAM than the programmed crypto
segment consumes. CCM decryption can also request more output bytes
than the engine produces. On SM8850 revision 2, descriptor FIFO sizing
and the order of BAM initialization, crypto configuration and data DMA
are additional requirements for completing automatic crypto selftests.

This v2 retains the four DMA corrections from v1 in patches 2, 6, 7
and 8. Patches 1, 3, 4 and 5 add the FIFO, pipe initialization, Crypto6
ordering and mapped-prefix handling used by the passing test baseline.

Base and dependencies
---------------------

The series is based on next-20261208:
  9506959bd8b31926e29de94eb4edadf4ff2b1653

It requires these two patches from Bartosz Golaszewski's QCE v15 series:
  - crypto: qce - keep the device resumed until the request completes
  - crypto: qce - split the crypto driver into core and crypto parts

https://lore.kernel.org/all/20261207-qce-fix-self-tests-v15-1-3724c40c8844@oss.qualcomm.com/
https://lore.kernel.org/all/20261207-qce-fix-self-tests-v15-2-3724c40c8844@oss.qualcomm.com/

The eight patches apply after those prerequisites. The public v15
split patch already accounts for the upstream ahash mapping changes,
so the complete series applies without a local rebase resolution.
The base information lists the IDs of the published prerequisites.

Patches 1 and 3 also change the BAM DMAengine driver. Coordination with
the DMAengine maintainers is needed when applying the series.

Changes in v2
-------------

- Add the SM8850 revision 2 4 KiB BAM descriptor FIFO configuration,
  including ring accounting, wraparound and partial-batch interrupts.
- Add idle BAM pipe initialization without advertising descriptors,
  then configure Crypto6 before issuing skcipher, hash and AEAD data
  DMA. Retain the existing ordering for Crypto5.
- Add a shared mapped-prefix helper using sg_split(). In-place input
  excludes output-only bytes even when mapping merges the payload and
  result or the input boundary falls within a mapped segment.
- Set CRYPTO_ALG_ALLOCATES_MEMORY for ahash request-path allocations,
  addressing the Sashiko review comment on v1.
- Bound zero-AAD in-place CCM decrypt input and reject nonpositive SG
  counts, addressing the other missing case identified in that review.
- Retain the latest upstream mapped-SG accounting and RX cancellation
  on descriptor-preparation failure when rebasing the original fixes.
- Add verified Fixes tags to the original four corrections and use
  wenjia.zhang@oss.qualcomm.com as the author address.

v1:
https://lore.kernel.org/all/20261201-codex-qce-dma-bounds-upstream-20261201-v1-0-c15d01b45bce@oss.qualcomm.com/

The pre-existing negative destination SG errno inversion noticed during
v1 review is handled by the separate patch titled:
  crypto: qce: Preserve negative destination SG errors
It applies directly to linux-next and is not a prerequisite here.
https://lore.kernel.org/all/20261210-qce-sg-errno-v1-1-5e3118ec410d@oss.qualcomm.com/

Testing
-------

- Tested on Kaanapali MTP, SM8850 revision 2.0. The device could boot up successfully
  and all eight actual qcrypto algorithm objects report selftest=passed:
  CBC-AES, CTR-AES, XTS-AES, SHA256, HMAC-SHA256, authenc(HMAC-SHA256,CBC-AES),
  CCM-AES and RFC4309-CCM-AES.
- Full crypto selftests were enabled with notests=N, noslowtests=N
  and fuzz_iterations=100. QCOM_SOCINFO was built in and available
  before QCE probe; aes_sw_max_len was 512.
- The hardware results above were obtained with the next-20261208 and v14. After
  updating the prerequisites to public v15, all C sources and effective configuration
  values remain unchanged. The v15 candidate also builds successfully with W=1.
- The local patches pass checkpatch --strict. Sparse is
  unavailable on the build host. No DT bindings are changed.

OpenAI Codex assisted with diagnosis, implementation, rebase review and
message preparation. The prompts asked it to investigate QCE selftest
stalls, address v1 feedback and retain the tested functional changes.
Hardware testing was performed by the submitter.

---
Wenjia Zhang (8):
      crypto: qce: Limit SM8850 revision 2 BAM FIFOs to 4 KiB
      crypto: qce: Bound hash input DMA to the current segment
      dmaengine: qcom: bam: Initialize idle pipes from slave config
      crypto: qce: Configure Crypto6 before issuing data DMA
      crypto: qce: Derive input prefixes from shared DMA mappings
      crypto: qce: Bound AEAD input DMA to the programmed segment
      crypto: qce: Size CCM decrypt output DMA for the tag length
      crypto: qce: Bound skcipher input DMA to cryptlen

 drivers/crypto/Kconfig           |   1 +
 drivers/crypto/qce/aead.c        | 183 +++++++++++++++++++++++++++++----------
 drivers/crypto/qce/aead.h        |   1 +
 drivers/crypto/qce/cipher.h      |   5 +-
 drivers/crypto/qce/core.c        |   7 +-
 drivers/crypto/qce/core.h        |   2 +
 drivers/crypto/qce/dma.c         |  93 +++++++++++++++++++-
 drivers/crypto/qce/dma.h         |   3 +
 drivers/crypto/qce/sha.c         |  89 +++++++++++++++----
 drivers/crypto/qce/sha.h         |   5 +-
 drivers/crypto/qce/skcipher.c    |  72 +++++++++++++--
 drivers/dma/qcom/bam_dma.c       | 143 +++++++++++++++++++++++++-----
 include/linux/dma/qcom_bam_dma.h |  20 +++++
 13 files changed, 525 insertions(+), 99 deletions(-)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261201-codex-qce-dma-bounds-upstream-20261201-b45695077c6c
prerequisite-patch-id: 73a27224cf2b44e0ad2b2aa08fc02f293a3f8ede
prerequisite-patch-id: 349d99bc9cc74c8ba5709000ff2fd30d50704d1b

Best regards,
-- 
Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

