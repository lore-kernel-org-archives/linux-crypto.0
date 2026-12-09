Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828951;
	b=wGaS+lAWr8NVhVG6RK0wNNLG60fQPkmqgkJhm/W0rYvU+ZD7lGT2lD8hJ++0Jw1cMw7Z
	 vbjecF0HoQCKThlg1edIjJ2BLvwAHpu4yE33maxR1W9hJv1UT5xPPI+4q2MvoEMFef0Ez
	 IfDOynHMQ6dWj0T5wLoOpsigfEYUUFCHEm4zm6ipGU+mIA+FEnWpwctepKJJE9WcIhne/
	 CsSDp1caK+XuD4LXFE5kgx8SjHGEVF8y3grK+iq3jnNPGhDQwZ1wseJBWMM8I9ZExGag4
	 Y83YiYh0if3EuFIBRaDyXhogukRczEixlDdTYYU3YVUp4KslyZCGlPuKBoowhyH/0XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828951;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Q8h4inwEdOV/iultZpSRkAgQ9Ab5QGfube1PhstdXHw=;
	b=qHVTiDxXLkRyPG/pTzCmi/tNeTmFGnhUYpvFw3tkwPchiCvWth23G/fuhCC6zvcOo7Ni
	 klj37TuGywp3C8kRXXGxwpUCK0IQkWQWGpfMZpDLQ4nrgSeYFcRoJBqnIcz3pMt+Skvye
	 r+qFErfJ8iOMY/LE9u0clB8nfOb+xga0Ms2whyVldUrqe7vPUsbgMWd46ayoJsxy/iEWq
	 XH7R9GYfAvS0ZTEM7IKrbH1Zs+vPvY7+XWE9qpvf6jOem3c6E4Yz8RWPCT09FSVJ+0uYT
	 sc9p463Y858Js7xKWzMg/iw7xvf8o7nfa/ufDNQq4IiDssFtX8Dg5Xjtt1KlcKQzNOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KPDfYahT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="NOD4/ZfI";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F18606A335
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 15:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3F18606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KPDfYahT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NOD4/ZfI
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASkm23088312
	for <linux-crypto@vger.kernel.org>; Wed, 9 Dec 2026 15:09:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Q8h4inwEdOV/iultZpSRkAgQ9Ab5QGfube1PhstdXHw=; b=KPDfYahTWIwEu3lS
	ei+89KmF2OiBQw6TvxaOAu+S0kIy1t4WKZY/HktPvoEUrcFhj5RwYWuymRJk985J
	Z6ZzZCJeOwJga5Nv+XUPu/NMRcNMuiZcj9Qes0jJzMQI4qgU2K+1quWgdgWUVlU1
	/cd0rojhyzu00F5qP1sVa25U1ZrFVobzBUdXusKFfH+6EWVpjpL64UUA2S+Z2cWX
	Ivm28Ru23ZrGrE73SE+D2uioKUGwurc1Xtm0jXw+hhbOYiUaLUiBfW2wGccethhJ
	7GofKCQYu88j44Cwfzfn/Lnbn4c4aY+wZWfe6BB8euN2Rain4Pp5yxvyVC6ED8ws
	d7kyjw==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173t6mh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 15:09:09 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-67a781c1069so1412112d50.1
        for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 07:09:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828949; x=1797433749; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q8h4inwEdOV/iultZpSRkAgQ9Ab5QGfube1PhstdXHw=;
        b=NOD4/ZfIH8dUcPuxHLE2cHezmMIxqPsB15v8Rj6XWZLm87IFPetiR5Bt/0xFDiemVl
         KtVhgwMgl10G7ZKpAB5vkF8yZkEooBszvnxa+sQS3qRSMWy1YkpqwRQRX9WVaDMT70le
         cKOUv/zbPtHL3Fh0LgyroekwaeiVi0C9kdwNTRXdEU9lr3v/2mG3bWr3RsZLGneD+RGq
         5OWXafyER8SkNdq+FS5MR7HEnXtHkyKf66MI71Hwo325NlX/TUD8hQwkn3tVXyLh7ciD
         oe2YQPvJHol6wSwmTbuSYKCQzLakqo2tW6FHREpf8BDDFlOrrw1eWpB2RLtTyvY76uwh
         iutQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828949; x=1797433749;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q8h4inwEdOV/iultZpSRkAgQ9Ab5QGfube1PhstdXHw=;
        b=c8lOdSXrCnMN5W93uFF7Jfi0iM/sJagDctF/SNiRldyHZQkpZAWNHzoloTj8hqjYkO
         BJXTtyPL2yfquWwL4EIgizNggFpIF3nDp/pW3CjpMKYnLS/iWRGlHyznLhIqGxg4rF/1
         bPpiXsm93+8WdRaYAuSaquxSZD6D2bRe8FYEhFJkL8MipZWomfN7AVIDR6lcGaqUk9Wf
         j6DQJCDmBKteIDIWpN/6ZWivdNKpwCBTpQCWoC1W19vzruKFAsDZoXmncHnyDNFaqpJ5
         rNpLoHz2D9xh/PwkHgOehLp1fFI8XPJ9XSeF9z1gqo2kPxymeMcqF34q29glProfkHHl
         imGw==
X-Forwarded-Encrypted: i=1; AL+hErG2QRzAKyDvs5z4iAu5sBd1jq6kEV+uVb2gJA/T1T+i3ahIuLAorxyRVFEcJXFLaK0lSe4a3qeEHNwz9D8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+IvmKPpBzD6KrrwKFjmk5jC+1Df6P43AvD18MQ5dV62WKpHDaG
	EcvKSkmpl3dQMIgF/HLqHG1J0DeyUBXEQrtsFfLZS8AmgQPt4TYY9A2ahIyyeCwUHw0Nnn4ZPfA
	Q+tOy0knjtMZtYDbFvnGR210Bet1NTa4tbEPnCCP/pamRNrnzR5mLy3SptYTgJsx29JE=
X-Gm-Gg: AZFdTZeQCEbWxV/qTFgUKdMctMgAyZweY52Fc0/dMmw2dH6eav09u2jMyQEkBGVehsd
	7PpFfzBB2zypms8S/akQODLrpNzgcYePhfGErY3L0gpCwXv91EXWz+YYPgHvBSnaXZuZ/juS6J6
	APGNNLHPK9mX3w3DioGcimYgx1k5ghmNC7T5Uh2lXfa8pg8x/BBkorFTTzaK92Z9R+bwwU0h04J
	BFh+cVDcHOOidl59kyVUiE6G5w7OuYxwVqgSPAEZrlzz6RjWW25VWErgbBnvIT16RrUYWgOx5NX
	Y9aGlSHHuUKcz2ayVz56sJNl1qwJqpDc46x/5KzFv2P3eoWQYOveO0Af3nY2y6YnH6gl0hJ1Rsv
	F4iGNydB3RYghvDWAbKNZ5oZkUqhl1oreHCDjCL8Tv7DPNF6P6AVmT5zusozjgAqTW/bWRdb7Tm
	nQlSv4RQiEkl1x1KpkIHpW8DV96ZtxozPIxlE7jlKnoHn1yf036wtrUwqPWPzTVpM=
X-Received: by 2002:a53:d00a:0:b0:67d:d775:3307 with SMTP id 956f58d0204a3-6802db98d66mr960345d50.100.1796828948589;
        Wed, 09 Dec 2026 07:09:08 -0800 (PST)
X-Received: by 2002:a53:d00a:0:b0:67d:d775:3307 with SMTP id 956f58d0204a3-6802db98d66mr960319d50.100.1796828947823;
        Wed, 09 Dec 2026 07:09:07 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.09.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:09:06 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:08:39 +0100
Subject: [PATCH v25 07/11] crypto: qce - Simplify arguments of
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
Message-Id: <20261209-qcom-qce-cmd-descr-v25-7-06fa78ed43f7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2677;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=aiKsk1GCZ5H375qlt1bC95jb6zC9DR1gvMgt0Qiz9Hg=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW79jwqBCZXOoxPFeogOH0nvJY/bBJMC0y3oK
 Gw8Wt4w6qyJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/QAKCRAFnS7L/zaE
 w+j0EAC1apQ4tKeTNmoMxwidJg5UOREsOFlZzHXXu/iBxObmMoU2euP4JbkCtfzsg9WL6wF7MVf
 TpxOiNyOToY5YFiOESbygj4AOiztfXb2aVL6w08ceqq+F5frEtLP3gZDVIvCeAzSmS1At2u0gBo
 yz1V8RX1XfeBEKn5TMY+1BN5nDOoLmPyZMH0YC7PRJidZXvQVm8bWyRavD5yfE0wRfOflUCNHh9
 xBy0sdpMDrNQPpcwi4nTDTbT39gw2dS1iQIBM/+yLhd/Nv3VYKSFEN6U+8BfxumthddnbtvfaCs
 RbEl54c59RWGM+aOethrmTpH7oPOQYerGp4GBNHdzz9FhEApeXZgP1izke4t8/ZnblZ7tu90b7x
 HPNdqulgskTaqngEiU+88YF2ZVFMagA8XoI+onpmS0iowYRnfWJo7xb9x3QW44MhWqTKxDgBMNO
 P0GSgHUm2LD1fP/+/cNhDL/UmQp7TsN9k53AsQzgPj1e7+APjLVCXBEtb2j+BdtrNZlngAqZPJm
 Twpu7woOd147WTA8R4UbqxzL/mzts1wQTUK9VN6XjBNdg3eg7oR1/Tki6AY3xhff0E8GFUxr5Yu
 X3c4PEqv/m4XPZHtBErMD4RX5Q51zeL7tDUuzQvAWY7HNv6gUUPVvDc/fM2T4oG6W4Rt+JWADhR
 Y+RD9vvqBuW7udA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: K5BoSL9_cuGsRFW3uUAkiT3IIeHN2mxT
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b196f15 cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=KKAkSRfTAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ZdBjTw1RFW7DKV3ZWpYA:9 a=QEXdDO2ut3YA:10
 a=nd2WpGr1bMy9NW-iytEl:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX3/KFfhIjwkd9
 O61mbTupvJHPMhe5rtTUrruNvUTi8fDRx1Ea30rlf3xAq1kVmUMV+KwqSwRc/ja6WLriloaC8U2
 tnFgM2wqxqSQ/do4qCmmtao75ZQuvqs=
X-Proofpoint-ORIG-GUID: K5BoSL9_cuGsRFW3uUAkiT3IIeHN2mxT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXzGjk7le9B3Aj
 lj0Za9LFbkpZmIqnPqI/Vgmu8qCtIPTTprXwzPR21LEgrs2M0XUCrUdhLCdiFhGCJKLFGpQUBA2
 Rc9vIDG912YN6D2MeFoQyE9cq5jnGYjrf8dDb1QfXT0vlMvlQyIwiq3+vCGvpBaPeez/pOKSBSV
 g1O9iy/LIXG6W8DTSf3wCEFdys1839dUMYsV1CEzcbeuHn7dlEeEDFG+lo71DzsOcvtZRp0+c4O
 rHNWklzmfOesu5TMaecgi4EUulrr5Ga2KzScij2utwNQytKSzS0aXR83JaTsDeTefWTGrVuJJ/o
 tkh9RNUrvBf0xagqdmq9dM9yfaetrJaGaooKh2MykNgMNh0FJOFsdjEEtQ8g/2PzVjz0RyaU5tQ
 oK5rL7Cy+UjgSbNUJ3Jxrxk1ROn3SXcyaliLowbQctVYdNbOBMBithe48mncsJXcOtff3LCqspv
 VEuCEQNfI4ZU2xfTgng==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090057

This function can extract all the information it needs from struct
qce_device alone so simplify its arguments. This is done in preparation
for adding support for register I/O over DMA which will require
accessing even more fields from struct qce_device.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/crypto/qce/core.c | 2 +-
 drivers/crypto/qce/dma.c  | 5 ++++-
 drivers/crypto/qce/dma.h  | 4 +++-
 3 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
index 2f6ebcc722772ffbcb4e384097800dd63668c51c..29bcf770146cc655c1f608e6cd936cd6e4c0d0dd 100644
--- a/drivers/crypto/qce/core.c
+++ b/drivers/crypto/qce/core.c
@@ -290,7 +290,7 @@ static int qce_crypto_probe(struct auxiliary_device *auxdev,
 	if (ret)
 		return ret;
 
-	ret = devm_qce_dma_request(qce->dev, &qce->dma);
+	ret = devm_qce_dma_request(qce);
 	if (ret)
 		return ret;
 
diff --git a/drivers/crypto/qce/dma.c b/drivers/crypto/qce/dma.c
index 8869b77484d8ba938f2b55be19cef4d1b70ef2c6..99ce93eac4d6e0327ec0eaa29cec206a3eb33c1d 100644
--- a/drivers/crypto/qce/dma.c
+++ b/drivers/crypto/qce/dma.c
@@ -7,6 +7,7 @@
 #include <linux/dmaengine.h>
 #include <crypto/scatterwalk.h>
 
+#include "core.h"
 #include "dma.h"
 
 #define QCE_IGNORE_BUF_SZ		(2 * QCE_BAM_BURST_SIZE)
@@ -20,8 +21,10 @@ static void qce_dma_release(void *data)
 	kfree(dma->result_buf);
 }
 
-int devm_qce_dma_request(struct device *dev, struct qce_dma_data *dma)
+int devm_qce_dma_request(struct qce_device *qce)
 {
+	struct qce_dma_data *dma = &qce->dma;
+	struct device *dev = qce->dev;
 	int ret;
 
 	dma->txchan = dma_request_chan(dev, "tx");
diff --git a/drivers/crypto/qce/dma.h b/drivers/crypto/qce/dma.h
index fc337c435cd14917bdfb99febcf9119275afdeba..483789d9fa98e79d1283de8297bf2fc2a773f3a7 100644
--- a/drivers/crypto/qce/dma.h
+++ b/drivers/crypto/qce/dma.h
@@ -8,6 +8,8 @@
 
 #include <linux/dmaengine.h>
 
+struct qce_device;
+
 /* maximum data transfer block size between BAM and CE */
 #define QCE_BAM_BURST_SIZE		64
 
@@ -32,7 +34,7 @@ struct qce_dma_data {
 	struct qce_result_dump *result_buf;
 };
 
-int devm_qce_dma_request(struct device *dev, struct qce_dma_data *dma);
+int devm_qce_dma_request(struct qce_device *qce);
 int qce_dma_prep_sgs(struct qce_dma_data *dma, struct scatterlist *sg_in,
 		     int in_ents, struct scatterlist *sg_out, int out_ents,
 		     dma_async_tx_callback cb, void *cb_param);

-- 
2.47.3

