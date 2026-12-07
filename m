Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636059;
	b=A/JoghE9GjF8dTRFn4wOLt2A6U7V+kVCMt/T/bmuFL0zhP2g+YJ/fcUowtQl/oqv7DZr
	 WESOaLJYzE8qrmQ38xSS+2psFSb5qFXwQ0RZYLCGw2620v3wVPfNciaFFEF3WYIRDRqWJ
	 0DBWSbGId6EwRQsr5UZS/EIEx1kUGqOcyuQosRAFh74PylZjjF+21pZcl8qiJpX9Ma+2w
	 fyKvuoiykkIlXQKvp7lJKJYABHgaTfuhCLIV9bUuJ8ACvtcknS+eRfIUE6PixLopTlBn7
	 l/3IEMugLvjChc9gxMw97kNtDz6VQ3NKkSoLc7jEDiIZ1kBp5IzHU5HFKwF6WkZ4HqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636059;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=;
	b=Fyfc+nLmQLgrUqAwIJPvZBM54acmt1EtmZoi3tSqY+Oetm0lG+fRsrmdJTMBkvK9vjt/
	 d/KfZv75dReWQgRe6AB3ZeNBH/X859s8fPa6m7qIyCklqzchHIarB01J7wtnNhIopXkL4
	 8brzyP2N1iYLfExLRgWtfaBunlk4m0TPI6RPUq3OUp5W9fbi8ezhujzo+2Nv4xwm7bxN6
	 Rn/ALhOvoHs9IL1MqCBsdeBeytGM9yesKmtTHtThIaibWoVWrLzSuuFdu2XrSBSM5VYdi
	 1a2U2Iw0WK04+Ae5gNxbIlg54d1ktT1Y7BxVJYTksNoNSK4/rCL1hYuGkdKzNJeHfWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pARyfpdz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kfdmfI67;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6885160A5BDD
	for <linux-crypto@vger.kernel.org>; Mon,  7 Dec 2026 09:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6885160A5BDD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pARyfpdz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kfdmfI67
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k1423275636
	for <linux-crypto@vger.kernel.org>; Mon, 7 Dec 2026 09:34:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=; b=pARyfpdzqmTpI6wm
	7fFoVyV95C4HXyj5kMJ/H7KMi8b7eK712EGuwauxB2DStZvcpJK4JSMDFFUkSPrh
	w+BgE5zNG5sjkdFwfoo+vNi1WinONUA2RLizU9uxp7COrzLgEyANLz55zzDfcZDO
	heFZB/vvv2B2UonMGql6tQivNUKe239ZX/CkrWR/fVfSHxwkylSDHlq+8NJwF6h8
	TqBWjKikeTV4yK1bbU9DMbSPyySJ88okRaJbs3F+3kBIh240CWpvgFtX2BXTh60l
	h0VmbnLK9JB7R+e0iuRc85hEW7a92EcsHq/13BniOuEdfXT/DFjG6XdKf4/YV6z2
	bhQ7mw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4xwd2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Mon, 07 Dec 2026 09:34:17 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9308eafb465so735139085a.2
        for <linux-crypto@vger.kernel.org>; Mon, 07 Dec 2026 01:34:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796636057; x=1797240857; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=;
        b=kfdmfI679fc+RkeEhOFSTknSRAGtInz60PybRraA5Slz/nS8zAq+Pm+ELgEwab5CWL
         GTFmts4X+9bzgQoMQD1tx/696i2tU8f6ubbl3jE2RTWM6Sk6mUFdm2aYdMpsSiFk1UrY
         SSBG2fv6/2rMAPVSQl9YqwhZFvytvu2iCQLsxw3Op65PS51Ub6eNiMSobahTSrxO8MmI
         Cf6IcYLcsAAHm+0PCz+cWWN9PCZhuhsPmTVrBsEEknto628wTnsGii1Ma/zAYC1BFpGv
         awheFvSEKzTEqzv317ku/srfMejP3/1Hr63eQI2XPjsMyYJC98Yam8a22lcpkmQmA3U1
         Hn6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636057; x=1797240857;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=;
        b=pgBer32aN0gZKZp0agb4Risj947p5d4Xog23DVvLl7M2MsmKKlRwsVMVsM4IaqhibD
         z1kT2IdWOJcksWVciJ929DTHHuyr5MLv0MdgjpD8jcsf6Ysj9WYxt9cmwg+g1IPkjbJ5
         8I+KcU1uJH/ygRWgWckHuIih+6z8HglfsfrI9ySEEn7ydSpaYpTKUddVJK79O3SGfm+a
         FACqEqye5oOX+yH5XocvZObHeqtSW3cIzXxvJIhR3vjNeSp24QCg3xZ8tWWE2WDVSBKL
         iGebJILrEafPL3okMSTKM/eF2jpuu44vZP7tLl6WG5+wzAr3rOOgQPwP6FbWZL8uHHSC
         lYFg==
X-Gm-Message-State: APuU4Z/BRqZ4LH6r5mw4PkQBI//fJi1t9KTcAsVKNg8X3hwmgTd+qJoc
	qNvwcmN/SxFOOekG4n0DuxTnV6HHhgAJdiYpWuLcNyIGd1+HKBwpmeQ+4PB9crsHf/3q7W3i1S5
	AnjKE0q2FLFFWwMv060TLXYZDvDbIONiTHiBSTDKCfbTBkV7j/M6cnHo8dhiqa8z8rbg=
X-Gm-Gg: AZFdTZcrdx3LDjZwBQfbbDBMH1b470qY643X1XbZpJcRZV6GRANDvQLPxYMUHJRYeMO
	ZQrwFBhqj9s8txuD1JkkzpdhJLwHrp5TgV9z1FKjZ3efJ3kbNPv0uTijpAlRax47KqSSSMB95hg
	vMhbRbEp5CIwJ14+8gZH8zhrR8xzjyA0AsHZX9hjAKdI6BzZ39r8gJvreRVj2x80RQlgk7uPFhv
	1Htp0rRlqeEX4V90pcDVU1E3ddQGU3Mh/xqoPqkgrCMrfKfQPpqaFDkCwFhw01Al/LQV8k/sQq7
	qMoik1D2ZaiEIOnztHGkzIjDWgnpPGHzjDREDdp6l9fqmYmAHZD3fw5UrQwh/FWMD1kMErycsli
	KaYzC3L/j+VmztUwA9r4awRejoUR3nB1M0ZfqGj3hPtCs67eip+fS/KdsmwS220ovtET/oDHNFz
	IU2xrnN8in43+e3dABTS8gNyhVagPnNcZj6kauv5/G50X1ggLnwBdaF1dbC3/m7Qc=
X-Received: by 2002:a05:620a:2945:b0:947:1d0a:c8b5 with SMTP id af79cd13be357-94a82dfabc0mr1451250985a.54.1796636056694;
        Mon, 07 Dec 2026 01:34:16 -0800 (PST)
X-Received: by 2002:a05:620a:2945:b0:947:1d0a:c8b5 with SMTP id af79cd13be357-94a82dfabc0mr1451247285a.54.1796636056265;
        Mon, 07 Dec 2026 01:34:16 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17b54f3sm114325975e9.2.2026.12.07.01.34.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:34:15 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 10:34:05 +0100
Subject: [PATCH v15 1/2] crypto: qce - keep the device resumed until the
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
Message-Id: <20261207-qce-fix-self-tests-v15-1-3724c40c8844@oss.qualcomm.com>
References: <20261207-qce-fix-self-tests-v15-0-3724c40c8844@oss.qualcomm.com>
In-Reply-To: <20261207-qce-fix-self-tests-v15-0-3724c40c8844@oss.qualcomm.com>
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
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrFn2Sey0hzYgqtVZTBcNcNMbpkOvryOlCQn8k0
 0PZ0l77PbaJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxZ9kgAKCRAFnS7L/zaE
 wyEVD/4n7FPBhVmp44B1VmS9Fo9ax2w88JN1Iprfu092cnHGXK3BOhqh1PcPkgarvJRsKP7D00t
 Q3GaXyn5A0AcrWXTF+3Z4FXsSi5zhMJZGaLkUDLhD33D/amzJhxpyova62naNDK514Bw72y9hKF
 W43XXzlWlA2uSpBraxve5GXwVg5aTmImPSp+r0gyvxRoGXPe4PDj5sGzTsLHTltNBrcswVbhTRC
 C1tnBMaK3p3+/MIL2uCA/Nyd3il+wYaoIoeB51eucNf0ARUBG/8BFR+E0EW5ZmItmyiVK8D4AXA
 5BeIoVrcgEzLfNlAUrMe+ixTQJVMcGZgcL0yYnX8hdde3w+llhFHf2dDUGcP8u28zhaS0McXBig
 mI04mLy7Ms5NIhCxedZib60KPIn/wKFxdL7vmaQgCv76Bc+6p0aogQhaJ4JV3tWli7OH74HtpMQ
 5WtNi+pwqMJomXg8j2VBw3N9wqfr0LygAj+NWJGu9YgFwyqUwL1yssIt6MVkHJxALZyszPRpKoK
 l3tnqKBIwNf8zeWbj+Fw9YzuIhnplLetPr5WS0CVGwXoC25wogVhRe294Ox8S26QbfUOQGwW+wk
 I0oR/Ew8RzKxzf647uOiCmjFokSHMLrw7rURXGMrqwXDejlDepJQQKmGSCrmfhuN5ZQLj+MIBC4
 jFv5y+54aCDLpMw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: N-jtqQXFzu83-zPnlPJe-4dEkheFvn_e
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX0yHNS6DAI5/I
 IVlZaOQdOx4+KrVzE1EdDpwODtjLHcUzuEglCtsiaNRSNDbGu36s0xSI5r3I7oAE/eE2ZO4QnCj
 VIoHRLJP+qqlICwNecmqKJZUI/pPFqs=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b167d99 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=TP9iFuVVejLwt_J5TtEA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: N-jtqQXFzu83-zPnlPJe-4dEkheFvn_e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX/7xkQDas+Pgx
 4eQGkf3SBZtpfxVNYtSUWkhcdg5q7Z3XplFsU6mXKcFVXUekQgPnJ1/wmS6shBJymAmEb6BicHa
 cKlo5lIH+0LfBMLCd0qgDQB9HdKwFAxZahBUEJOsdNPBOQ53uU29hfnlYQDYYfNU+PVDVn4E1u4
 +QDhlsgVudllK2VumMhGt1yC9rwulmB6y1c8t79zVMdoIwaWiaORyO2ry477vTYAog4eN1Gr3CK
 ztezBQ0gg/NxatFtLU6ZZNObucV+yLwJwX2fKN3zpqdTbnnPkrHgK9pQv1A8dt/Xt8UhlxR0Y55
 Lg9sbUzT+nj5XezDAaZt8lmeCQ2X5+yjgiXWat/qS1VI0EU7pdYTtBm0XkW82epljsUNbxHiM1E
 tzANn+d+D/QkGPe744/yfY8BqQPF9Nf6gV/btB6ztzwFzUxSCpEBT3chcewhGj3LpbzpmWf504Q
 tEP/dFlEBuscHSdAdKw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070027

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

