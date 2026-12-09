Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828939;
	b=oWAshwgxOwYT5Pl8xxTUQDO1jysyudK5vJXan6h9OeWNpBkaDxlowX4R6Q9y6FSOhEtS
	 X8E3doXK69iYTr1GMkPysIX9pOh3HvadwuUNqYVBC2mbdHi1EjucG8nJwFdLbr1ZElnDo
	 is6dkr2U2XdUMXp/t4DWFFJX4Tf+sUTLwy2yI3NKjkz/P8IOIvoTCQGKR8c8cZcNoxpM9
	 8171dMlIyIwphLBarQNLyLLabfIhFKKBUFjdoeibmO9uuiJF82uUSRraeZ2EKPURXoE3y
	 vNWzdG5pFNNhKbI74ZWluVaJbwaIvP5Ml2pFeIIolyGDV2W1G7+/NPKCvFoc3BvFNhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828939;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fUKRoroBP+Q7HnlwLo/1oh/BrH+o6guK56jhm/XVaUU=;
	b=gE4lE5n2WNID2OqtZMNTRHQVSmjBjDcPPAaUathXuQXFQ8m3Hbgte/ndgVJL2+GZcAgn
	 chananx6U7YWrmkgFx+QvKvgSGUA2t1Rgtt5wni7/t7TwuSAMJSkDddPlONhvXeri6rxt
	 OCV+1YGLq0fZyHGC1AH+mFjv3jTuQ+UQ1Gng5lxJ4sRtPI+6IVkQ2bfG6fArC5GJSGsdp
	 giJzwAEWdHY4mMSSGiUWDQMJ8qgEeDfhduDoL6LoMToR6WN4/ZA4NplY/uqt3IozDsCuY
	 abvwAmTrhYJmc+0YdGSEbLmyopx6XzE4VdxLwkxsEc4QfNMafpDoH1GsloNUK5VJltA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U0p7FuB5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="UANrTN/Q";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA251606A680
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 15:08:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA251606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U0p7FuB5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UANrTN/Q
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASjcj3088211
	for <linux-crypto@vger.kernel.org>; Wed, 9 Dec 2026 15:08:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fUKRoroBP+Q7HnlwLo/1oh/BrH+o6guK56jhm/XVaUU=; b=U0p7FuB5u9DckdL+
	iy66tuKC9kJGesnTNbFBhPKS4VbJ3qnbYtujRbLmcckMKsbfuOC6ljiPVsi8F+gV
	jEaXvXk4/hSP2dDgCzpHvfR9/I07CMuO+Cm+1E77i09/k8Slya96jpWxwZtUCVX/
	JQ8gR3+f7Z4JxQB13mSmv/+DeIr8EbUK/+lBg6dI8uygFOxdd1GhHhAL0o7yID7z
	g5tKsBn3xF0jzXoWFxO5aIDiaEinpYGQmnu0AhEcw/zfscx91koGL6quds8t7jUA
	i+GwHJq7grbvC6bU1PVJJMppYcdyKo7z3qyaZzM7tb61angE3G/etlfO2Rg7FmQT
	yDasuQ==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173t6jn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 15:08:57 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-68017322711so1805312d50.0
        for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 07:08:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828937; x=1797433737; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fUKRoroBP+Q7HnlwLo/1oh/BrH+o6guK56jhm/XVaUU=;
        b=UANrTN/QpoEcdPB6XuYHBE+eqFAxGbZ3IO8GdqzanBIeSZyT6rQ8j5t5fjGsTSVzCp
         2jvMaUZNWpWgdij5aMuaEeMLV5oAxS1/B7j1R9TfYX/5rCFM/6hGklrzLpr8/5Sy+0Eh
         GcBFVtcnnIIMZadmamXyxgbAwyXCIcuq2SPbTEdeRtelNi0TM1F/EHzgaTyGR3C0uRVh
         EoLLR+oNkD0gBJlTsCMVDDe+8KJxWGOlhxewXXGbreKpVPeeBqvT1jk+Rq1ACZKlH4tV
         8S55lHwnLquIPuRd1iD+F/IPgJQaMvlXEv6xrpNHAIsaqTGADL6X0udHoSzCKEgPZ4Tz
         KUrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828937; x=1797433737;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fUKRoroBP+Q7HnlwLo/1oh/BrH+o6guK56jhm/XVaUU=;
        b=trs/ntEueO2g3l1of1Cd2oM3CO2hfOWybvzGqeWremC5JWwomelEtjdiVJzCIszrZ4
         N6+sQxJ7OyrDQULL4LZp34lWc5liwABlvoV2ai84DzX6jVngOEbPYlL9lo54RnjsYjVM
         uAJk274FX/Un9DOn6TwrKsNsGpu4V9SyMlREec5bcLdWRboMZq4U0siG2fTCo7Uhta32
         IJ+ndEUrcAFgsiYc3FryX4XN4zFN/F3Z4ml9s8LpBpYWhVaTtaaBTa06CwlWzKV8rEpM
         wZ78PFWipnBVolLgRW4R22il+FMTHetDxNF8B5UT+KniDYJxiFSBvwqrf4kwetp8rTWp
         n0vg==
X-Forwarded-Encrypted: i=1; AL+hErFilTiwFPpG47XvD0XmFlWH/U7D9Iv6IJQUAe3Rhq52RJzohmE6p5ENA2sAjozkYgn/5uA5WQN8sWxQxIE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+AETi04tQToo4freC3LpKRh1c0qQE5MgLdW9R1Z4/6nsUF9GS0
	tIsnp6C1EtFfqJKIm+VuictBEUZ66BCNkZ9KpCVgy7hh72fcPffa5hHI66sIobu8EEHlYfOMFn5
	sNPJWAGagt9xXFUlYPNZhIr7MzeMXdksA8ZY1c8k61hEWRk7Yt7/Mxfy2staeI3GlJwU=
X-Gm-Gg: AZFdTZeGnhgeb9MTUJ+jNx03x+aVmujgjRQOM0SZtpX3cxwwRzjO3rYxIqc+B/dECcT
	ASfvQlvKd0gc3ePkhidTg1f8YtrLgk5BB1lM9hVssm+FevXw3FMCpkDis04fbXCNyqAetYhH5dm
	inPFh5PFeqqK+0oFHIrrn3byY4Wf1PzcwiU36c+EeV0XDAhvW8Q/kOGGxK6SZEKnxT4zhXpxdEh
	Ju070x1X8p51tKopLDdePR8MJUYQ10giTEIi47yZEuEmq+Lj/CBmOjwlp5EVHGJO8YV/4yGWGTY
	UbxUx90LaGPxCPov61CZWJPCxV5IY/jZTgq/RGG8jZTxgAsvqct9D3wH/KWHCKYbL47T70AMJ6J
	5phKWCw010jRGW8eZ9LoSmqpootwGxQ8FvAg22ytP5Nx21ID0522LPahBqiPSp7YDJQ4Z+qUtd/
	eqsfeb19tJKO1eEoft4DrNJltNOa7jeTh3Sg1cuKtlbEzEbBj0/y8FENGV4GjhP+4=
X-Received: by 2002:a05:690e:c81:b0:67d:e933:44bc with SMTP id 956f58d0204a3-6802da8c0d8mr1071478d50.31.1796828936896;
        Wed, 09 Dec 2026 07:08:56 -0800 (PST)
X-Received: by 2002:a05:690e:c81:b0:67d:e933:44bc with SMTP id 956f58d0204a3-6802da8c0d8mr1071439d50.31.1796828936477;
        Wed, 09 Dec 2026 07:08:56 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.08.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:08:55 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:08:34 +0100
Subject: [PATCH v25 02/11] dmaengine: qcom: bam_dma: Add
 pipe_lock_supported flag support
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
Message-Id: <20261209-qcom-qce-cmd-descr-v25-2-06fa78ed43f7@oss.qualcomm.com>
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
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1807;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=YEQ/xy7ZlngXpnp7w2uQVk8BzkTeEt3SH+dewZrdVkk=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW78vxbLGlWptZlz6SJRREL8C1iDr1vkUva3v
 sl9MW2bCVuJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/AAKCRAFnS7L/zaE
 wyJdD/0W70t3UfZN321BPosipoJPHyeQTsD/zlenzLpIs2sZa2is4Ubfr87nRYVwiaGYsgVVzJ4
 01ggrc7AkF0ppUXiIiII4r6ULhHlhkfntlFcl+8xLvITe3oOBkdRXsaki0U+f5Gmo9DC/2fzu9q
 SOo5If8uJY4wAsnCSZnFlZVPqQdzmtVGDcKc1QKuVru9EXPT0SO1RP/FRKgDFnU5prNGT5JgcWu
 Avze7Z0jYsJa63OKPj6RUbxCLQP5LhZsOjDdwdaGV63bwwkqY7QYrkcy6YhKRvw+1oKfJFHLXLs
 OEToDf5Kp0Pn+uchvTRrs/plrgrvVUQpm2fD3exsA9StCXO+9wfDprHI2nPFnd8UKOA0SJG8z6I
 nRdSgS9k268+MexM1Yqk48DaxyAkFK9xpfLUWkStFcrIkPG+C6v+bi24HJ5xtO+Q+Z7QSKxeRPE
 YBQkFG4xtkau78+9ViyBJTIUBG5JW9SIbsrTpqNIBl3b/RkY6C3t7+0Uc3RyGJp9OEFIpnIshxh
 BJ6GJyj74lgGDjZ370KIPpy73Tj7uwiHEXetwSxJ09OQIOlw+53WCh2cZUF+3kse0tNMDNBVRTj
 ZvQVO3XfTXl1Brsh1ZsRmxMh+Oh8hvUWKfbTQ6gZzW8pEUFEFGVKz/eo1wz4tXeO9ZQYWTxdue1
 Jr/dnxgFkUV0WKg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: MRXV-dW9hNIR2NkI-xD0UuBuZTphJCjP
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b196f09 cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=59KIZN_EGYqszQ9KW6UA:9 a=QEXdDO2ut3YA:10
 a=Epx66wHExT0cjJnnR-oj:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX8RDcH1scwAU6
 kZMhtsum9ZNh1GNiiW8PKPfNbRVa/oTtWu/r7UAnjh+eYi5rIib/l0YoaA4alHaO9GA8212s0ap
 nvQezc78kpHw/QIyN3syAt3Tlfm5qtE=
X-Proofpoint-ORIG-GUID: MRXV-dW9hNIR2NkI-xD0UuBuZTphJCjP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX3VsvLApkneZe
 Wgij3SHxGY38YvNgbdvVhajYWCJwfYGexqnWMdgnz5txgz6PC8xkmOFPT2+w3q7epaV2FWbx9Dm
 uJ9pHtPQfXjDAF266CTysKyvna1W23P92UGjmcOMKWyq6K4e60g2klSD9DBBnncTl9/+2Zdgk7Q
 mOhsLoj/XvrOMh/doiI/EcbLw2AEF2PzAi+KcctkVKU525oupYOOpuF0CJqx8FouoO6udk0BdQz
 Hez7DJqm2soaecTNXwtNrkFaMOxkIIxxmP3aicu1WdsTsrdCBkUfeFDR4mUL5QH27gxnPqqLBE3
 vGWUX0vZ10OqDaGFxwW//ksaqbcGk+eyqwRJYS9Qkunfxh7YdfCr69CNYSpjmoIMz7yna7UBatp
 YKFjRuYT5RamAbvQFpCSYOdtRKh01JxzRCSHWypdHZsCtNzZ2ptXMU15lYXvlsmtBoWxt0x6jpL
 whi7IyXuCayvS/2PTrw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090057

Extend the device match data with a flag indicating whether the IP
supports the BAM lock/unlock feature. Set it to true on BAM IP versions
1.4.0 and above.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Acked-by: Manivannan Sadhasivam <mani@kernel.org>
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/dma/qcom/bam_dma.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index 5f213cfeb036c505f6826ff36bd9cf0d7215d4de..a501bc009b24bcc9e0ad8531c0dbbdc067bb5d7f 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -114,6 +114,7 @@ struct reg_offset_data {
 
 struct bam_device_data {
 	const struct reg_offset_data *reg_info;
+	bool pipe_lock_supported;
 };
 
 static const struct reg_offset_data bam_v1_3_reg_info[] = {
@@ -180,6 +181,7 @@ static const struct reg_offset_data bam_v1_4_reg_info[] = {
 
 static const struct bam_device_data bam_v1_4_data = {
 	.reg_info = bam_v1_4_reg_info,
+	.pipe_lock_supported = true,
 };
 
 static const struct reg_offset_data bam_v1_7_reg_info[] = {
@@ -213,6 +215,7 @@ static const struct reg_offset_data bam_v1_7_reg_info[] = {
 
 static const struct bam_device_data bam_v1_7_data = {
 	.reg_info = bam_v1_7_reg_info,
+	.pipe_lock_supported = true,
 };
 
 static const struct reg_offset_data bam_v2_0_reg_info[] = {
@@ -246,6 +249,7 @@ static const struct reg_offset_data bam_v2_0_reg_info[] = {
 
 static const struct bam_device_data bam_v2_0_data = {
 	.reg_info = bam_v2_0_reg_info,
+	.pipe_lock_supported = true,
 };
 
 /* BAM CTRL */

-- 
2.47.3

