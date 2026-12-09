Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828952;
	b=l5rAcNoyd59HcxSSdUiDdrsl8UY37m3nbDEIim4Whcch/pBJQHexbuQK4ac5knbwsdsu
	 kLtaddb88fhLnyvNDq91w3iQyXVeYQx7R9pVNeiN7wcLGloRoH32zsotIxz80FVasuR1m
	 VNvEchrb6f6MJ6Ml2UnarmmCaL7Psiy8a1fDL14dkRXnhZefuF7GQ5/M7quw2I34l60sF
	 G2vpWXVfoj3pBLak+GF/E47TgTGf/cOaC+SlJtsPwSq6lr/GohTYMMVUbcp/+Q3h+fGZb
	 dpz/kjkuXjcp9Yb8+GKwjrPG+QBbSVbmDRNYtFfhXboZdW25JXWiAC4+3XWlpUw6ZbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828952;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MS61Fl3xuyd+Yo5kKy/U5SL3N7603l6w+vaCHLJTqIw=;
	b=EQEWjccd6lB9ifMyGIe3DVuNGgs+EC0ulpJLG/d9LHA0WDghW4P+Jayp2UbZhW53I6NE
	 iubYp5ZdVn5DurecKBKSJuEjduIuVgv954rMajYVcKW4JmZ6MrpbfUwIjjtsCU3qKwS54
	 zO6cTuLVnoMS32DwAlXi8Bw7AVJDdnpH4d7JdyowzrrX9SIJaR5RMFbbnxVEXMjsQqlip
	 1CyDQYUyUCvICl9xwepTT9Pa7beiew4tq0imThLF6xVud8WBZTiHIkvezxcJr+WOVGwbb
	 s0H9z6hXpFtLKYUjp8K5DMnXuorVULApAfQEMpg+2G+XOUpQOP8o1tK6l2hl6OYUqRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PuQcAy2e;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bG+5YXNT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C8F606A334
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 15:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69C8F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PuQcAy2e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bG+5YXNT
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Ee0rG1658572
	for <linux-crypto@vger.kernel.org>; Wed, 9 Dec 2026 15:09:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MS61Fl3xuyd+Yo5kKy/U5SL3N7603l6w+vaCHLJTqIw=; b=PuQcAy2e7eqQ7yro
	kFIYg2+uMmgs9moAHy85HGSW034pwUbbxR0KxHQmcAa3x4T7TyL7BEEmiOUycEg/
	5pxp9GOkoM3jnkCkfJjQQecX5MqlFPtezlfBWE5f4LUpOR0HXH6GfL7YlUKDJZoN
	LWtyqbVSAADIuYA3c6lwyyTO9/ddr/4lKauKhflJ0xOpbfJyfLEX7TbKcPKemR6b
	vA0AIz6fTP+fX+n4aj3lQsr+N172xMYRTKlJdNNG8hR6pcWxuAAMEiQl5nxpnqe0
	blFfTLKD1T7k+WDB7t7M4W2x6Qzqoqg2E64EsfuY+laK7NcGzCWsdrkQOYvp7FY7
	FR9RRQ==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv84gs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 15:09:11 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b0bf2140b7so18502517b3.3
        for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 07:09:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828951; x=1797433751; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MS61Fl3xuyd+Yo5kKy/U5SL3N7603l6w+vaCHLJTqIw=;
        b=bG+5YXNT516cYJ5HYUdaQlRxM9tVVYWPvUYGZL9Y+imkzZHzoQ1QqPtx7CuhvA+fSA
         IhX9LehdsTfyZmiUhqVW85nm4Bk58f3KE7owO2D5PS/f+rSJ1eoJCt4nyVyiBSxJrLll
         wx2qbzHkVyeKzN4qzXI1USfKtSW9y8BHbp5dPIY+T3GMD9VrbSJTYRkGAdPMvTQ//m/C
         i5apnuC+PQl58GG3UlbdyHYSgdSKp9/bVhRr6OsC/Y0RXcpQx3ZiFvww6zVAisjSauvU
         k/1UXhyneLLo0SOlM/1OLWJeTqY6P5qeVBkqJ/z9xsEQen3vtUn/rZ6RZXLmZ5xDLkCp
         XZ1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828951; x=1797433751;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MS61Fl3xuyd+Yo5kKy/U5SL3N7603l6w+vaCHLJTqIw=;
        b=sNWHkqh8nUqTkGI2ysRJSJUs+X6Ur//B/wAz3+cnXxUQI20OTKXuP9ghDW5cW1IadE
         0pVQfBYq3lWZorYaFV8qWxDSZnf3/pAj6LETJsv8Kfp4FYtSafMTzb70/xdbO0S4jvfT
         /oSqGawrwpw0Z1ypZcyKcpQwSKtzrGgKM+dyUWM9Px3ASlexHLSmiCoNz4ZJZhIjNvr6
         W1JkcuWxECm5/4W1Zqwud3xPjWFdEu3j0tSprgJQ5qfbTs37cnlmSYzJTZqq3SydUVuE
         WceTgFMpRddWBp8+3yepJTSN1KL+jo341Pm6jLeZx1QvkNyVRR6feursd3+rMlNpmLJo
         C3TA==
X-Forwarded-Encrypted: i=1; AL+hErEG8dh5QsOeKMPA+pENvCjWYGxUkYJ1vL6SA0gzZHGos8qB0VqdhXrhftk4FJ3zP5s5Ug2FVVDTgGfSTvA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+IIRx/7/f5zoQsp9mnmzAtfxbgpiqdxSTq604lTHWeMQp178du
	+8bpLjcfYezDbZrUnroVqwe/a1Swmii1d7sZEW8wYazQmbeKbDCDE7N440K21nqoK3Crx5QyMur
	o5/5kGMV58kJJJwxd+ezFRzVHAObk2e0jlHOcAL3F7a4hcEjri8PbHw1HyH4SGob6ibE=
X-Gm-Gg: AZFdTZdR63Nkk/QMlMt82vR6FsU6Yh7eLdIbDqUgYkfj5n7OtlzWHbzQ6/0FgOud4dT
	3rwZs1uBH4hVO+bfhtG9VzyPlFGAMBJR0sZ5hgVLz0acLgLhbbG3YUhgUNBijL2/H/u+Fwe//VN
	eaC/dwimvxGFWimChSHCxY5qDCO6nSPDJNQOBsaZyuuL+fhlTYGcS4uEyO2tP0sy0hL3+d5GK3K
	FljJcatBTofA/XGgUFmrp869NhIjffikAenXP5Kd90SzcqjbpqDVPPikuunbHXZZp8DHW06JTZy
	BbujcGizbAvjqx22jRuGx/cY0bVcsdH1Bf54uzJdEWsMHHhWJ8tMcio+iyJctxVdOQPerF9M4xZ
	AadUBvvge/XXCYgzuD3NgP/BEEoqQmyx/i87DAPZJhw5C04M1LFzip9Cr1bXc3ULuC0ro/4f6xs
	EroggJA3FHpW8vLhTHbpHAKiZh6JJvX2hT3aAfOd7PIl0wpCMKaFDsPopcya+ztos=
X-Received: by 2002:a05:690e:1c1e:b0:67b:e4a0:30b with SMTP id 956f58d0204a3-6802db06e38mr1540218d50.31.1796828950728;
        Wed, 09 Dec 2026 07:09:10 -0800 (PST)
X-Received: by 2002:a05:690e:1c1e:b0:67b:e4a0:30b with SMTP id 956f58d0204a3-6802db06e38mr1540188d50.31.1796828950287;
        Wed, 09 Dec 2026 07:09:10 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.09.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:09:09 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:08:40 +0100
Subject: [PATCH v25 08/11] crypto: qce - Use existing devres APIs in
 devm_qce_dma_request()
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
Message-Id: <20261209-qcom-qce-cmd-descr-v25-8-06fa78ed43f7@oss.qualcomm.com>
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
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2353;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=eR8ZEiNqz5up/3ZWp0sRYz47U60mEAtP5V5AM3zIE/c=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW79A1KbtHTwAZ+hYgmVkooDxIBJBGY1A1f1T
 lO1ihpG9GKJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/QAKCRAFnS7L/zaE
 wySrD/4nWpNYLC/3HGo79JRvmHqP1E6Fj8yh9Y5IVdA7IzSaLi50ROMBKj37drMWxrSE7HWUDYW
 1p4yUUIJ6fngAya2lcZvLbNj+sJ4pV89VNFq38cf6mPFVz35m08wE0Yv62c6DkoJqpnMjB8HhH5
 6JTbUvdpynZb+Q0x29rb3MjH8s3S54VdIlnQk+yhRjiZhqQZLzP8n2VoUnCsnGwU5z6n9jCZ4Yh
 JF13M8U3Ox6A/slBV+36RPLkE3MIQAnbsCc4abthy9sKotxnWw5/kOmPlI3ZV6W+DiPAe8DJ21a
 opW5iy6ghDi0h8XImdGtcTE6MJ1MbpLie4hM9L2YG5yIRqkPysptzm+wzo032fFWL4Dj+VSX1z1
 ZiAdk/npQZ8+b4jB7HdfLg5dDzDTFBFQa73vecBa1JZxRoKJrgPGQYhebadalkHLfr1NSWAZvb8
 6Bsygb1NYHfisbyFX+d4IuPsqnGnyDAsb+OeDQPls7Ha7/PtR8fti0oHKC8Hw0b5yN2ARnUL4t/
 16k1WLAnI7kKv/SW9UPmVlM4GovqmUaqRhvjgfabvQkxbVNxqzDRPUjpt1/PAe+Gs7FB0ZgrbF1
 XgEuqzOtaLQ4dfu9axA2Tqa95f4n1i1lbT34BQcpwP5kUq94rx+8NXYwrLuSiSfaNWoSx2lsDG8
 repAsNEU+bAWMlQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX4BbovmuAFrIS
 75AmezGTDOZ/s3edIuW+HLx0ZzzWsYMuwSQd3NjCZDI/dLh0IfB76bZiGQu5jn0/ZuR2s4QHKJs
 PVud5YYnot0Q1et24xRErsdA4t0k2PU=
X-Proofpoint-ORIG-GUID: lIToZevmb2NkopB-i-pt0XFSozwLlhz9
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b196f17 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=r78XHnC5kAO70zNBxnsA:9 a=QEXdDO2ut3YA:10
 a=kA6IBgd4cpdPkAWqgNAz:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: lIToZevmb2NkopB-i-pt0XFSozwLlhz9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX5QYGXN+G1Hx4
 GvP6FRGE8WRZCGnEnXVKWjHegCJHEi2K4FooE5r081zH2Jz+zEFX/wBuAhckOS3EReZIM47M/W/
 +Wjw5yHTU3UaVFBFBhFa5HGLp06V6rMnsAapLPq71uj70mwYChj2X5r8edQeVpn1KLaOhyMTIf2
 2BhjMIauw7LOgvxnkYQ7G59TBszqStZ9soPmXC1B4Xzj8oIA0c2T5pl7Mt/lcbXEDYS+JZx/QfE
 syxAH34+TzSr0uWObMAsr/VCD/BizdO1R0//V1rx0oSkI2tNGEHujspBjf7lXkjRKeNlQMgXO1D
 PtrBhpSiEJ7yRrsmxm206wdaY+mh6Ug5XR+ldrnC2Mf2nCWAoaN2oWhKLkrvz66q9A5rDl+x9Z2
 rWl45dzLJJb9uOeI1DFZyB4JHX4TQFJkO2bQUEEdbhHlO9KZbeJZy8aEALEzzOyBkOMV5ULOC1s
 I2de9eqsEe0sFc2NfSA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

Switch to devm_kmalloc() and devm_dma_alloc_chan() in
devm_qce_dma_request(). This allows us to drop two labels, the release
devres action and shrink the function.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/crypto/qce/dma.c | 41 ++++++++++-------------------------------
 1 file changed, 10 insertions(+), 31 deletions(-)

diff --git a/drivers/crypto/qce/dma.c b/drivers/crypto/qce/dma.c
index 99ce93eac4d6e0327ec0eaa29cec206a3eb33c1d..e424986f6040fe8ab705d5b15e14d110b349bc06 100644
--- a/drivers/crypto/qce/dma.c
+++ b/drivers/crypto/qce/dma.c
@@ -12,47 +12,26 @@
 
 #define QCE_IGNORE_BUF_SZ		(2 * QCE_BAM_BURST_SIZE)
 
-static void qce_dma_release(void *data)
-{
-	struct qce_dma_data *dma = data;
-
-	dma_release_channel(dma->txchan);
-	dma_release_channel(dma->rxchan);
-	kfree(dma->result_buf);
-}
-
 int devm_qce_dma_request(struct qce_device *qce)
 {
 	struct qce_dma_data *dma = &qce->dma;
 	struct device *dev = qce->dev;
-	int ret;
 
-	dma->txchan = dma_request_chan(dev, "tx");
+	dma->result_buf = devm_kmalloc(dev, QCE_RESULT_BUF_SZ + QCE_IGNORE_BUF_SZ, GFP_KERNEL);
+	if (!dma->result_buf)
+		return -ENOMEM;
+
+	dma->txchan = devm_dma_request_chan(dev, "tx");
 	if (IS_ERR(dma->txchan))
 		return dev_err_probe(dev, PTR_ERR(dma->txchan),
 				     "Failed to get TX DMA channel\n");
 
-	dma->rxchan = dma_request_chan(dev, "rx");
-	if (IS_ERR(dma->rxchan)) {
-		ret = dev_err_probe(dev, PTR_ERR(dma->rxchan),
-				    "Failed to get RX DMA channel\n");
-		goto error_rx;
-	}
-
-	dma->result_buf = kmalloc(QCE_RESULT_BUF_SZ + QCE_IGNORE_BUF_SZ,
-				  GFP_KERNEL);
-	if (!dma->result_buf) {
-		ret = -ENOMEM;
-		goto error_nomem;
-	}
+	dma->rxchan = devm_dma_request_chan(dev, "rx");
+	if (IS_ERR(dma->rxchan))
+		return dev_err_probe(dev, PTR_ERR(dma->rxchan),
+				     "Failed to get RX DMA channel\n");
 
-	return devm_add_action_or_reset(dev, qce_dma_release, dma);
-
-error_nomem:
-	dma_release_channel(dma->rxchan);
-error_rx:
-	dma_release_channel(dma->txchan);
-	return ret;
+	return 0;
 }
 
 struct scatterlist *

-- 
2.47.3

