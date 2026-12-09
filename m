Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828955;
	b=GcJA5vHFB/1w/TRKBYZrr50+y3/1M3qUEM9UZJ6whAWNhdPa6ta8GbGmUVkpDT3fa6kc
	 MNT5WMmjNvsQKo/PT+u/9yj8ptFumPnHYjiN3Iajwd0gCPI7QH1vEZitb58kzJe93zerm
	 7WNPBLTpWaGlgle5CYlgeHJJ1ErsXxmXc0jaERx5YCt6jweR8+M0RSlxiz3wthnZsrEVJ
	 I70ACdU8kzHCFTABaEUae3AW8mqOaAEDKmvDsfSvS3t/1uBN862xprg0ufM7/Izk7xMjY
	 jSILNU2d31jouDU2OlAwp+gy6Gr/TlmRkbhqh9UE5fDJc67q+U3CsxJK+nvvqfIL7mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828955;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0WUEElN+Bdgb0cxNoRhsvpPXezmzHn4795JIa4XIafA=;
	b=Li+KCeUqJV2v4DZ1Sew4H5t/I8fSb4jE0lEDQmhyOMLORKUKylhoTZfIQ0OqrMGh3yH4
	 bnaxN47GsIT+TThiTZn1oNgFk6nh4vxWdDxBrOi+5cALNcRhqoo3ckRft+T2AO3+4mFgO
	 Zhr8Nr1oIXqvmidpVNOjWt4C6QPJHF/gjFny4+EVyY4P0dJwzOOdw61NAMoWGtAINClwO
	 Ehil6lDssulTcd8pwB6jrLy+LbylKKyuQhOGltucbCDixqMqqTPGrvrbOMvmeUZ82WQC/
	 hxP6Up6f3CA81tOY3Y59hn0uY7NSFLT7wOzVN7jAzrRht58TnuNi1lwWCur2I0VRX2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JuwU11cM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UdPGazW5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD99A606A6B0
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 15:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD99A606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JuwU11cM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UdPGazW5
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASkwn2234390
	for <linux-crypto@vger.kernel.org>; Wed, 9 Dec 2026 15:09:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0WUEElN+Bdgb0cxNoRhsvpPXezmzHn4795JIa4XIafA=; b=JuwU11cMXzzZD6R1
	pwfLBk+YWUJBYSImMqeFmyjKsZ2GDXKGYLq4gw0hXR1NpCM7SLYGyfHV8+k+LXWW
	Vxp3ARXENHcjYOCk2xi4/CD/ikxY7U29fy6N9iCNC+0Xen0nrT6n1rQ/PWYz4EKy
	Bqq38+GuDgc6T+qUlDT0eJq1jPwZy5TvMbc4v7SDrt8fxUJoH/sDCPIbPzOjYtyV
	zb/+jg37aeTqHdvU1Kz9KqbzjkcGTez4CYevL3CYs2249FjRHTAN78b/JksmNyTN
	N4JRNFeFEfse5e9HUJlrCTKg7ZlA7wDRhk6L1BokQJnas5XM785H5KXOmIyOldwd
	hOv5rg==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcjxum-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 15:09:13 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b3b74c495dso16604917b3.0
        for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 07:09:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828953; x=1797433753; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0WUEElN+Bdgb0cxNoRhsvpPXezmzHn4795JIa4XIafA=;
        b=UdPGazW5+5Cz0tQIE/rQFpkNXgSjsEUtf6kCNkttIMim5K8B8nc2SRRHQob4jSJ/xZ
         bjn1FIulc6qM7J3byBTHS0+zGTvaxPQ0M/OoBnd9cep8kDeT5SFmBKM1LGqz+PZpcDFQ
         4q9/ADRDxSvm2mlXVPl3Pf6+Utc9QR4+/GoH5YIp8ZPtkM951AYqjLMbfmHxEfb7rDzj
         E+ao8Mp/Jakgnos54z9K0H09ySDHzkGJeLwnCGzumPpQQvLN9bAJG2/yRw2AnKDPBiKY
         ZkuPstAO+X+lW27DXp+iHGrJp/FCDc9Lc6CLGxrnb23mp8oWaS6Mk8Ub3Hggko1r+zmN
         sKeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828953; x=1797433753;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0WUEElN+Bdgb0cxNoRhsvpPXezmzHn4795JIa4XIafA=;
        b=V9AP++k7/XUkBZ8kGT304qGp2iEKUjLQrqY7jSvXA1lp//6UlylCL8A0QPllcATx0j
         HXW7AJxRN3gfi3x8WnYE1jLryMy518YKt/tpXxRN32z92KKR340eHmeClEHsqb2nOMdU
         tRZD+FJD+PA7g10cWSfF6WyWU+iN/Uyx9jPFZRvpuzC+ZSRwTnuNX6UYVUPENvUlXJ2J
         RAFhH46NwxCBxfCD25Xss4TDd458eORhzJ3Be03UFHRz3h6jYxSm0UQ30lGvRfblY99n
         iaZiHXhqmiIKsAfxqlRbv56ZddSG0cvd/EKkzG6xv1xY74oN+5kQVsTivNZKs/7Is1tO
         885g==
X-Forwarded-Encrypted: i=1; AL+hErHSg1/zQ5yPmeWxaDMC23ik03ZDSFFoa83ieJIXF/TqsbCdhoBeHoNcwrMdgLlUG2orILYziXWZ+YrO8F0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+l74wchTgORxq5tzCVqlddGmB/mYzvTUo4unuJAqfhLyYszu96
	4cyVTLV5CfNfuxDDNZDHQTRJHVdO9CztuOjgo8NVldl2SsKoqvYwVEPdmjZi149uJ9O33vjJOEL
	T6Uj17Rf1mup54yuQBig3HRL6v2B2na51jvYChv4i5DpCGhCDrh2mBkTBPsudugUd6/s=
X-Gm-Gg: AZFdTZf9s/N1AH6Edxu11NX4tN84HOnE0gApikyorLitrLrr8VKs4LDRtQk573H/oF8
	46RsoK5nbxk+EYnA81faPihk76RgcvwoOdFAv5VGvhmf41oYFm9mqp0aUlvxpvdwIBYSKkskDfB
	vdF89jLjfVZjRGTkbPgc7KRDMDe2KxRjB0x236GoxRrEybJGLSn5OrrL3O14hGOFVka+KB6zCqB
	ecjq5mnX8Vg/FT4h+aE7ux3IAsxKzdbvSkPX9P1WEf/ZmkOTi5ssmg7XMYvIcStNHoU9AEq9djC
	+ZBLv10awEpQZ6Ymk9y0M7foylABXMsxPi3UV67lmU7U/VZCsE0FdipOAUze5vm5P5UkT+KZZ4M
	fz4VZ1L4f42rvXgvjQjk+4NgyMKaQM1yjkDBXPacvJvNnzoHKWuPHUVYzPYvJ32Rt/znbTTpOq9
	vSdT9Fi0FyracUNbuK/HEgVkzx4f0xUvbczsZxTl0stY4J6pYzJ07P3FrO/H0hBHk=
X-Received: by 2002:a05:690c:e3c3:b0:8b3:5969:f25c with SMTP id 00721157ae682-8b735a97405mr9125227b3.31.1796828952964;
        Wed, 09 Dec 2026 07:09:12 -0800 (PST)
X-Received: by 2002:a05:690c:e3c3:b0:8b3:5969:f25c with SMTP id 00721157ae682-8b735a97405mr9124987b3.31.1796828952421;
        Wed, 09 Dec 2026 07:09:12 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.09.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:09:11 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:08:41 +0100
Subject: [PATCH v25 09/11] crypto: qce - Store the physical address of the
 crypto registers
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
Message-Id: <20261209-qcom-qce-cmd-descr-v25-9-06fa78ed43f7@oss.qualcomm.com>
References: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Udit Tiwari <quic_utiwari@quicinc.com>,
        Md Sadre Alam <mdalam@qti.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Stephan Gerhold <stephan.gerhold@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Peter Ujfalusi <peter.ujfalusi@gmail.com>,
        Michal Simek <michal.simek@amd.com>, Frank Li <Frank.Li@kernel.org>,
        Andy Gross <agross@codeaurora.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Vignesh Raghavendra <vigneshr@ti.com>
Cc: dmaengine@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        brgl@kernel.org, Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1984;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=FCbapWxIJ8qgctByTLT4StQam6A2627gQ2yc4eMxKvQ=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW79LC5LgAGcnCtNmNI/l3fKLT8a0wErI9u1X
 oGq/JvnsDSJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/QAKCRAFnS7L/zaE
 wyLKEACi+g20KBHsAcDlz3kcpWElAwsU1pQt5ykX3CUTUPgQwPsY6zKj7PAYcDhZltCixWfxNBy
 kNDA6eNqGYJWl9GZTAj/FrIdLVQ5er+8nHjZplw9l57QJH9vkRCGAE/BhX+CLHIhKSJtSrL5SDj
 1ajXZo5ZRuAXzHDEMrOJEy+fmIO/gTbhWSryMyHhbmEu1uuNq70N6rg0Xop+wEYlH8Bm89OpV39
 4yoob7LOSSq6A+S/CMS9ocm3H8Nw3G7mcTl+xYYb6zpumTVPfo/A88/+A5sVQj6hUwH+H3LBMjW
 M9ULTRWK2+E2HXN45+bv2rvNgdCWbegTEDqj72k7lPHBuZB0n0gz0t/+Pn3mFmAHyM/gaLakUGq
 ZTY48zssOGFtH4GuMhvL/ZgqGGCO4uNWmh12cPzX8OufvEOvwtSMaOOu0QtG2bAx7IAS+FIY8zw
 Yj6iiFKxFjwqtwMj6g/p8pUk719TdhvK3FybJioy5KzbaSla8ExZNhsgKqSklVgAzqsptLLZURG
 LmOwal3KK1aEYlxAdmlRVilrS3CC0trgT7xKk/nZVvZ4KpROSxwR5Z8b6txpPol4yfgNG6s1gkp
 9P/NE3hwpqFa3ayLcKVWFmqrRMOh1FmFgquEYPWfgL5yyL8ocq63uwvzHcO+c30g9+Axlhsrjyb
 Ba2y5Y1KJxi/pow==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: t3zfuZBrlRw02Az_G2wxKV_3ZPWducPn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX2ItDWhvcGo+U
 ijPASKJi3zHvsyIclE/0vz0Vr2IKmF2LnPW4ySbWlJgiZAyiOZVUSgw5pd3b5YP85MCYlJ7OyH9
 fn4OxVvQ/vOZpQHib+W2LYvJQl0kPPU=
X-Proofpoint-GUID: t3zfuZBrlRw02Az_G2wxKV_3ZPWducPn
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b196f19 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=KKAkSRfTAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=IL7sIRrJYBl3fnX2S7AA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX3mkhb7m2sZFw
 RVKUJyIuwUjEFAhBiqGqPpjDwVmgHRQ9NQXJrl3QUudxi8rniJ602RzoNjOlM+KzzMHOAnuSwc1
 c6h5BdLNMXFNXDEJGTc1aYIAPPn1Loe9BeUOBDheO+MYfIrUL77urSndfd5ewaCKCkk4eK4xGlZ
 V9LZzZpr1AXHCIP6Y5rAKSEOe00t/lS0861p9NV39Z8BbifCCC/mZGB+xciYxnyzABrNDWXViWc
 KLiQTfGiiHtOOcSCr5TL8n2lnvelGdvFCzd0ILsB8TkcdPTQi1/wcjrPuhpddI4W5+Hqv++iBP8
 A0D7/lecNCVAg1D+e5pBx2IZYy0CxJNeQi5+2ueYREHd2F9ZVG8DEAh4OFKqiiofxlg2XVk3PvL
 KGeexGd/ctbQe8YPtLs1Gatg+HlIk0O9UrJBx4oMVb9MKA5ggFRAj/G+SlV1g40q+fU10yHrtDz
 kclyjH/9QrcDYY/GVZQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

As the first step in converting the driver to using DMA for register
I/O, store the physical address of the crypto register range. BAM
command descriptors address the registers directly and don't go through
the IOMMU so there's no need to map them for DMA.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/crypto/qce/core.c | 2 ++
 drivers/crypto/qce/core.h | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
index 29bcf770146cc655c1f608e6cd936cd6e4c0d0dd..198b826a797444aea4523dc209a8f8a5e8dc0301 100644
--- a/drivers/crypto/qce/core.c
+++ b/drivers/crypto/qce/core.c
@@ -316,6 +316,8 @@ static int qce_crypto_probe(struct auxiliary_device *auxdev,
 	qce->async_req_enqueue = qce_async_request_enqueue;
 	qce->async_req_done = qce_async_request_done;
 
+	qce->base_phys = res.start;
+
 	if (do_register_algos) {
 		ret = devm_qce_register_algs(qce);
 		if (ret)
diff --git a/drivers/crypto/qce/core.h b/drivers/crypto/qce/core.h
index 53a6aa0fa71b337f28301c0093c1847e30ddd803..fac9ec80d8b16b6c842ed86d72518b1913c176b2 100644
--- a/drivers/crypto/qce/core.h
+++ b/drivers/crypto/qce/core.h
@@ -30,6 +30,7 @@
  * @dma: pointer to dma data
  * @burst_size: the crypto burst size
  * @pipe_pair_id: which pipe pair id the device using
+ * @base_phys: base physical address
  * @async_req_enqueue: invoked by every algorithm to enqueue a request
  * @async_req_done: invoked by every algorithm to finish its request
  */
@@ -46,6 +47,7 @@ struct qce_device {
 	struct qce_dma_data dma;
 	int burst_size;
 	unsigned int pipe_pair_id;
+	phys_addr_t base_phys;
 	int (*async_req_enqueue)(struct qce_device *qce,
 				 struct crypto_async_request *req);
 	void (*async_req_done)(struct qce_device *qce, int ret);

-- 
2.47.3

