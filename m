Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141228;
	b=AvC9eI8KNK70kqzk3E55eG22qbE+zBDN56zepq+3VM8keFQ+gdYoZoVuMjTpagEcEWPW
	 iHsIgtJPBFxS/opxqaEdBTpAdJpc55vf/5IY/UVaALNyE33AX+8c1QDnFgvYdJ/4BDee5
	 bvig19OO4jMGmzWDSZYV/E6M3LNqbFIoGlLbNZ6rLaeV1vTsNjccyIvj4UGhXnfF0ar5A
	 H119jJGhI7bL1IQWwe95GEx3p6pVsBBTvNFeU8zZ0XAV6hQYC2gqYRzauMWvIatdQpLMQ
	 xt1gTkYyAODX2uC5Px3SuUcK/3boTrKUc1PXZsoRec2dbCvBzbZicipVy+z2PJuvbhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141228;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=;
	b=kYJsIOWdqn/qmncuXLs0VdiX+CfKK8ScdBYqf41iooEMik2mglqkIQ2kp836QNq+/gvp
	 jEFvKPcovYa9tjRDpUjFW3QW12byF6lgEQLFos/+Qs7LZcXTNKU8miTbLKCGU4U1EPQUI
	 QLj1OgALHuCSOxIBHOv5qcwGxaaL40y5IbzaNvTAtGyhMNG4CPo08T3CCm0x1q+1Wf5oh
	 JV3WR4bZ22bLVdP7JS3YhJ8hulbBniPv+yvM2FYf4OOGBtdLqMnOK4bCpRNelsP9JgHMR
	 lQWAkQIbxIL7XnhLsYQaqmy9Ra2IC0UkBHdR7AW8y7jSm+fC3ccl8VjYSzoqgc1WfIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oy7XLKRm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EABhArn0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4905606A33E
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 16:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4905606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oy7XLKRm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EABhArn0
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6suo1079602
	for <linux-crypto@vger.kernel.org>; Tue, 1 Dec 2026 16:07:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=; b=oy7XLKRmft7gdYoA
	1DlaZBmj12IMJHna8egdhewKTl/zDKnaGImVgKb1c0VKr1bh1+bJkSuxbQ4L5ipH
	Lwos5dYQ0C8jdmfaCy791lOB+V+BadJoi2VbTg03UkcuhCvhGPYzKxtPwemgMnQa
	h6LzWwHq780WrljlROjrlUA8Af2TGy3dHX34P83O3/KCLRqikJr6Qh98NcRT1e/L
	PEEEi57ZLMA41/WTeXo66+r6fuJxC9ttdXht1Oqf3zLG7o3uaFZenHaZFnOFNYjK
	ER2FluviibOIIUfOzFYeHpKhGBO/6Tcp1wBfW8WAhqHAGRIKwmQqk0J68D5izudT
	y6VMsg==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth2pqy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Tue, 01 Dec 2026 16:07:06 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67994010b21so12195113d50.3
        for <linux-crypto@vger.kernel.org>; Tue, 01 Dec 2026 08:07:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796141226; x=1796746026; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=;
        b=EABhArn0j6l05DyguIDYIIF/EaNjLMmbde6sRQ7Zfq8IjrJXTrAzSPVY+pvdxXQ4Lg
         JTnmHHSptsbTb2xOyOqs0YCselWZiMAkr4DZlGFyEeBcTB3CGskhFX8DMJY0rHHI+YKW
         u67cDn5I0eicq/FnMJukRqe3uNuJ9UlRexdQa9uYv4Hsm5nVUyWHa4M7WuptmfmPfGgF
         MQePJhDVgC2AkYxjEjOSbOM9AhcVqhK1fk2vh4c0WWON7Jd3D3WI3L2NBxe0WOpJ77XN
         hcKjOcn1Wu17ctxBOkw1syG/X+ofYiUYIu/6coelPGjAphMVha6sMTOx9nxHqGF2e+ML
         /inA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141226; x=1796746026;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=;
        b=azI2MukwSjjISi+kjUZkTV3DbKjOds3aqH95P3onGS9BDbUoQb1u/SVPrp0EEe5FSn
         rqG7UUjU1Iz0pnhoP6MEsySMB9R2J5mJfh4jZnkN/EuheUlBIntbDb4GIHDj/NSnTLcI
         N7O6pEnSbDXZQrokEcfc6bqlOSP0C1nhBltrTLFofjgDi5nGpnRiftgFM9mZBaW93mFB
         YjXgkmjTOQHdqYtFHDUukGdhTVsGhx/JtfDogU2dl27Tk5bAWNRmnIpxQtAt+4yw/UgD
         U+MyZnST4yL/25z+GeWUtEASk4KBgSqkYCBkpKe2bWuji7qdg269I4zx5qWBSMYrHi9F
         86Kg==
X-Gm-Message-State: APuU4Z/oCDAk1IHEoglZ3oOt1omJ+6DYVEApQ7h/1ex3je2GVfNOHzir
	R9/XhcCzZYxTET/AMR54UZYYrkPCq5ARdmExSzGfGbgINb8VWPDf9cZi6cidkA9aOXgTIA2sOZV
	P3LmNthTY56Ng5oQeAlGNZAL8BkuFAljr7RnUIR84F8EiZkILku87WuyFT9hSyk7dr9A=
X-Gm-Gg: AZFdTZee9Deoob5O5oTav6m5W9nnEBAKmuYAIyzJ4R4VLqPPAV2wr8vrbbQ16PVN7kD
	CXX4Bt38BjbzV4EZXsL6AD4f7tIJ9znzCv91ZWaaEn+vLUWlU8H4QBCR3ckdwx/PAqL7QV873AO
	TIQ6IclZvgISc3Uq1+N/8D5DadS/NXSapgFqP7u8/+ikYizlP8La7h6Vhll4mH8rDZ2DlDidEMa
	HJQl2Nz2JMlyqNK0Swlj4wx3tgzqEQ7eGlD5gCPc8DgJkHosuKJR+W6azBvgVnuhpnEse8lEOrY
	2dIN68lQVBEYBNSLsQ/HKhncN09Wp7VEqJ5wmqV4jzgQO9tuwTZlO3+kcq7cCfGpVijrEZ+1yNA
	tpVNpM4C4iFaEOK2RtcTWRROml68G8LdGYFyXzH0r4FlwModN0y5k/397XgO0WhdP6EpHUVj8hX
	wOLeQPi65XBeniBAtu/YB/NXk2FAI5cJTVwkLY1R4YOfSSaZ6Fu9/+ydXnAoLqZKg=
X-Received: by 2002:a05:690e:4813:b0:67d:ea5e:e504 with SMTP id 956f58d0204a3-67df45054ffmr10096540d50.103.1796141225841;
        Tue, 01 Dec 2026 08:07:05 -0800 (PST)
X-Received: by 2002:a05:690e:4813:b0:67d:ea5e:e504 with SMTP id 956f58d0204a3-67df45054ffmr10096508d50.103.1796141225354;
        Tue, 01 Dec 2026 08:07:05 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm846888285e9.0.2026.12.01.08.07.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:07:04 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 17:06:58 +0100
Subject: [PATCH v14 1/2] crypto: qce - keep the device resumed until the
 request completes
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
Message-Id: <20261201-qce-fix-self-tests-v14-1-7323f051aa50@oss.qualcomm.com>
References: <20261201-qce-fix-self-tests-v14-0-7323f051aa50@oss.qualcomm.com>
In-Reply-To: <20261201-qce-fix-self-tests-v14-0-7323f051aa50@oss.qualcomm.com>
To: Thara Gopinath <thara.gopinath@gmail.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Stanimir Varbanov <svarbanov@mm-sol.com>,
        Eneas U de Queiroz <cotequeiroz@gmail.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Eric Biggers <ebiggers@kernel.org>,
        Demi Marie Obenour <demiobenour@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Russell King <linux@armlinux.org.uk>, Abel Vesa <abelvesa@kernel.org>,
        Udit Tiwari <udit.tiwari@oss.qualcomm.com>
Cc: linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, brgl@kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        stable@vger.kernel.org, Pankaj Patil <pankaj.patil@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2329;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=30DV3TatmaJGzEBckzy+MzOTswpOTB/KBoBu5D3va4g=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDvClXA/ipZG5Z666aBlJnVp5h5cSVB6fbUvXz
 Lg46w+qc8aJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw7wpQAKCRAFnS7L/zaE
 w5NMD/9b65C8lyBOBg2Z/RrIaqLilMinE8dEWeIaOm+4ygYFUm9+ELJEKR8nyxfsN2W8Lnephb5
 WEemObd19168W7cg0hhz1uaEWpBQJskNKQn0CeNuW0fqRboZlWxIXzg0df2kHor2tPEEa80SaTi
 AoTjOSZImDfWbp0N1am+25KZ7OCtx+fIwaYClE8SDz9KyUb/aM/qlqPkKU+PMU7wa5FumTPW/Hu
 v6coC1yuajGrlxW1627LWTkjMmT2Avd/UTCHMQo1zXS/opO9p23KZ2wFkWlhlmeCTr8qJ67BYwB
 3QCL1b4P+p4zdkDGN66nFoLWixFevMIc4PWxBtPyBpK2mIQykFUl/cRzy78hCveLFd+vZpR2jBr
 ju40ZltHRhI9611Kgg1QPw9r7DhiSqb5/7y2O/vV7chjyBNEKpw2mzVq60i0s9+AaraxYTCA6gP
 nmJ7lHsL1u0WPZ65CcF4cLz79BfLwv0eg/UcGiVLymClp3a26LcLCAvDgiPTtlq2W+X3toqq05b
 xK1DYQXChjrlojCzJF7Cn5Jk+Jx1wg+kpdwLqXScxy4lsGqqNvcydvGi/1BBH84i/4yY4RS3IsB
 5jKuaHGEznARsP2vmu6yPvadEUFZLpYJJIe0IreCbogqzLWbDL5dAI2c/xc7+VnkhSUn1irLrA/
 k1I5i6ffNekw0+g==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: AbvsN65pm82-Nq5Tw-l3JMFoQ6omuh7A
X-Proofpoint-GUID: AbvsN65pm82-Nq5Tw-l3JMFoQ6omuh7A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2NCBTYWx0ZWRfX4g9qbXaKIkMI
 X4mpi+cuO85NK7klbu2EzqzmywRx7wVuaQvpuqBch/KFEUJgq8vIVCS6b5e3VURZFObl7nn8Ig8
 QuOWzhzUL+xuOZKc1MAtei4sO2amftw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2NCBTYWx0ZWRfX/4605q1gp0c+
 Igw9Ij4ibqzakteSObILkSfOAZ5LrjTKaRtmRPSnKVrjwu6/X2r+XYbZ2tC/lWF8WbyVI0jCrIt
 UytAs9YJDKs2D/AioIGxCfzqNGQ+B9EuPv+ydXeviRwKiWjPAN/lFbM+qFIlkE9H7vVNhOvMJcI
 SLdh8VCo4CJd0Qx6bXCvj8NzDWIlBhi31UCQKJ0MIhikAvbwxxGXTGImxszwrta25hfB3WZBuT2
 BiyrIXk0jR48C5i+XtdsJLDd3J1pCg4WvDMHi7jZJQE6Q+evC44uqWFTj0ruP7ol35bWMbcBnx5
 UlaAcIrOa9OeKuAqoTAA3iWWwUZGovF1jVFSqyE9Ab2WXO7HrhRJeyaQIi2a64zzKKxgrN+166c
 PEhWSzkdxlCDqmDrXkhrOAsA7N1kHnLQyOx0WDpl3+N1EAVJmoOVCPeFA3ZH6t2R8P7wVfg1Fup
 LzB3sSKt6B/n3B+xmLg==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0ef0aa cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=TP9iFuVVejLwt_J5TtEA:9 a=QEXdDO2ut3YA:10
 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010064

qce_handle_queue() only holds a runtime PM reference until it returns but
the request completes later from the DMA callback. Autosuspend can then
turn off the clocks and drop the interconnect vote while the transfer is
still in flight.

Take the reference before dispatching the request and release it in
qce_async_request_done() or on dispatch failure.

Cc: stable@vger.kernel.org
Fixes: 6f5569203bb6 ("crypto: qce - Add runtime PM and interconnect bandwidth scaling support")
Tested-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Tested-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/crypto/qce/core.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
index ddb4df3d227f801e566422491b488c5fcb777717..204e330f530946988b831201c2165b8420f73ee1 100644
--- a/drivers/crypto/qce/core.c
+++ b/drivers/crypto/qce/core.c
@@ -92,12 +92,7 @@ static int qce_handle_queue(struct qce_device *qce,
 			    struct crypto_async_request *req)
 {
 	struct crypto_async_request *async_req, *backlog;
-	int ret, err;
-
-	PM_RUNTIME_ACQUIRE_AUTOSUSPEND(qce->dev, pm);
-	ret = PM_RUNTIME_ACQUIRE_ERR(&pm);
-	if (ret)
-		return ret;
+	int ret = 0, err;
 
 	scoped_guard(mutex, &qce->lock) {
 		if (req)
@@ -121,8 +116,21 @@ static int qce_handle_queue(struct qce_device *qce,
 			crypto_request_complete(backlog, -EINPROGRESS);
 	}
 
+	/*
+	 * The request completes asynchronously in qce_async_request_done().
+	 * Keep the device resumed until then, or autosuspend could gate the
+	 * engine clocks while the DMA is still in flight.
+	 */
+	err = pm_runtime_resume_and_get(qce->dev);
+	if (err) {
+		qce->result = err;
+		schedule_work(&qce->done_work);
+		return ret;
+	}
+
 	err = qce_handle_request(async_req);
 	if (err) {
+		pm_runtime_put_autosuspend(qce->dev);
 		qce->result = err;
 		schedule_work(&qce->done_work);
 	}
@@ -155,6 +163,7 @@ static int qce_async_request_enqueue(struct qce_device *qce,
 
 static void qce_async_request_done(struct qce_device *qce, int ret)
 {
+	pm_runtime_put_autosuspend(qce->dev);
 	qce->result = ret;
 	schedule_work(&qce->done_work);
 }

-- 
2.47.3

