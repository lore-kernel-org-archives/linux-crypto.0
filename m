Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833451;
	b=OERD0B++efmPrKPGsl4H2HZ8l7nroxxvvR5GSdZiUjagYK5AcXCD7E0kfcYo3xdm3p07
	 94xbix+c8h8GsO4gc3UiUnB6wn15UlRCOFIrkXJH2VYhzlENjvZtmbMvDy7mpIyMCEdNI
	 ZC+e1+eMKQK8ZtP8den+s2PMojINkQm0iLTV2vOKSWBRDkrPQXAfu4lXy6J18evcIIs8Z
	 K430wa9uXdukmaZro3xcfM9SoUiTQrKkYYk9koFgslZUFOI6ZqnrVYXW2ZvSHd7E/c9iA
	 d6v72amEvluRx97LW4bqrYeJbgWaLSmCQY/Ppd+BNm7YPXzTZ9sJtHHpoeThQAVOYAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833451;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MDIGrUfdBHv+iOi4+S7/l6exkGFBuFJxG4Ri8BxXBQk=;
	b=zwSmuBAyY7UaEFpULd+s+IEqH4R2N2oz4zZh1/Hr8FM+ii4FqeW+8fIlwmvoL0o7kATN
	 q35JJZs/BOd7GVU+WmV5pb8M0GmIHKax7f8a9DVMKbPRB+dtRNUAHO0poJeanEPV0xYL4
	 Pvi5JdCPWRJE4V3X+hQLhcRwoXklQ9DA3WXb5MB6JR/YSx6Wm4UVEdWpQ9cK+1IWAUmDK
	 djpygpws1OIvdsY7Yp+amM86ZmcmNDjgclmiUzqFhbfPWStW7uejgjY6sWftXmNsOUBRk
	 DdNqWtHMehRhFCaef8p+rTL61Eq657sgMq1ST258cRNSBaE7cQuzVIuNd9PbBzNbCMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="T2Eiv/fY";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XXnmO6ma;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 610AD606A32D
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 16:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 610AD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T2Eiv/fY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XXnmO6ma
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Edodc1658501
	for <linux-crypto@vger.kernel.org>; Wed, 9 Dec 2026 16:24:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=MDIGrUfdBHv+iOi4+S7/l6
	exkGFBuFJxG4Ri8BxXBQk=; b=T2Eiv/fYw7ynYAFjkXjWj6yt0TRag0uLnmjnPz
	dWDzP2VpqY9RTXZ3pNGIILubSY/GKGAN9BNc5AGvABq4S9u7u0XZcOUbXHua1rmb
	ScZByRfdFK+d3IU1ANBvfN4p1Qd+ygDrK6yXjPTf/f+fwHbAo6NzKwbjQnINQ3mh
	LYIlsNHdqWiNTXj1qstNuYWd34fRYfApFA8Mea8qvB20xF9GycNvvSjsBw2m1Z5k
	WwLF6MMTBB8VVcZw1JnBE5wBVArvq6F2Zdv74oN272RK06081o+/rfYrmT+T1L66
	gCEPThdNtq0/R31sJ5NfdPDZmPZFQ4iSOeTHCf198tiJAUeA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv8jyp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 16:24:10 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8bfe396acb4so893954b3a.1
        for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 08:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796833449; x=1797438249; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MDIGrUfdBHv+iOi4+S7/l6exkGFBuFJxG4Ri8BxXBQk=;
        b=XXnmO6maCC1b+F9BNW9/SvjagkvKmPnTLpqY7PSBX3LTPm+ZwPl6rdzqVLaPRlwcPv
         WvAimx4adRSJ/qM7/tcOehVSW21O/aBrG8NKnHWug2cj54T7DBB6DPQqxDacrXZQF+yk
         xdV1yq2SCpEO+33w0/OVald/pFFzC9F5iF2NQ5uBsxSW/7mo4jY2QqT537rrWT4jRZN+
         QxRtfX+1E+WBbVtfkA8xq44eFev3n6CTUmUZzN6dhV09syBPXXa74/QaHILIjksYF4R2
         Uymh9S5vUaBG7Hn1A1OuvWVahcaYzTVlpyI/qrUbEVis48sFYIWGhmxiwI1t1jLCA+Am
         t18Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833449; x=1797438249;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MDIGrUfdBHv+iOi4+S7/l6exkGFBuFJxG4Ri8BxXBQk=;
        b=wsbo8+TseZ0+TgHZqmO9tUgV3h5ykEhJQiDOyBMMq+wPCRgYuflj1EI8i7rgGWHlPs
         0yePxSDSkFyqN1rjAmhZ8NHBOB9CcOuStm2b7PnkduomO4L2D0F9WPF18mYToxq/76BR
         ac7GJf+KRzqafRzu4Uu3xQRMn4Z9QLMNNX2vCjjeMLqdOJ1rBkYffVqSXui9EW+5eEhB
         jTmOU3KSdidC4luZM159EhThWe4A5szpk8fwVD8r7kpwB7KGBAFgbgX0e6gAQ8aMW0qB
         ST0uqSzQr4rcdcKOWQPWDQy3O1+ziq67Nre8YmtVASvWU88f9CKGBvq5hYpYo8IhqeeJ
         ax6Q==
X-Forwarded-Encrypted: i=1; AL+hErGJVUTaio7OeX8XC/CyWD2AurmRHmelEMtyAb59CSF5irQfW9BQb+vIM+TYHazGxsZEfVYeZzWh04PoLiY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJsFXvxWPy1lpkXBgjPayFfRmEolXGbp4MsL8H9Swu7l+MK+bI
	NO5Th/8c7ME3t3sW2+o1gTPbijqUOboexmgwDKRn4u0l3icwVNqzzT8pgRItoMjS6DKquAQJaaT
	NpKOov+xbiPnLAjnDBm4c7MAijWopnOxReTxlooDSDHf86DkAWX3EfY2yr/9VVi6Ej/EJcrXJmE
	4=
X-Gm-Gg: AZFdTZfXsK2wxtfRyQyD67mJBzqmmeczUL+oazL5nySnuq5Xvq10XrwFxm57zCMJQ5/
	qJ5JwMpnv+Tcl3qHjSWb7fU2J+Lk1XpVHNvIp4hmcMeFA4c6f+s603K5G87bUnEvORz3YHmah5c
	jOyRzWBvQuRHmDZdGlZVo9nBikPpBec7EX7AQpcIoXmA8CgasU372wx/3RSDfwq6h6QPKfoxQGh
	4xCtXC6PGF2fyR5twdokqZY2P8mhdbMuNiVUa74Py3qIF7VJudM8qCLvBtsoXfo0vUUOtL1LEP+
	XIVv2Ktomfo2lLoCo2Zuv6FOoViZg/FTJRg/pWOS6S2R0VTcyb33jsnSgDFRWef3TN0CPFe2N+5
	Vls3CYuAMKYnfrywDK5wdmsHjgiDSMoh8NH9tz1vqM88bjB5XYDD+m8/skacdWKxVGS/jrOn6po
	yMdiXRC/FYHweSruqDHD/g6RartX2Xmx3HMzOU5f43aglvYg==
X-Received: by 2002:a17:90a:d647:b0:3b4:574:3bd6 with SMTP id 98e67ed59e1d1-3b86f396b6dmr3892603a91.66.1796833449264;
        Wed, 09 Dec 2026 08:24:09 -0800 (PST)
X-Received: by 2002:a17:90a:d647:b0:3b4:574:3bd6 with SMTP id 98e67ed59e1d1-3b86f396b6dmr3892571a91.66.1796833448656;
        Wed, 09 Dec 2026 08:24:08 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884c7a8efsm2707882a91.10.2026.12.09.08.24.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:24:08 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 00:23:39 +0800
Subject: [PATCH] crypto: qce: Preserve negative destination SG errors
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
Message-Id: <20261210-qce-sg-errno-v1-1-5e3118ec410d@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAIuAGWsC/zXOQQqDMBCF4atI1h0aQ2tpr1JcxORVs2iiMyqCe
 PdGscsf3nzMqgQcIOpVrIoxBwkp5igvhXKdjS0o+NzKaFOVRj9pcCBpCcwxEW7O6+puHmicyic
 94xOWg3vXuRsroIZtdN2OuOSxXHdh6mVk2C8di9nQ3z8VxjDlX8aT2rYf1Hu6cakAAAA=
X-Change-ID: 20261209-qce-sg-errno-e4cd06527ebc
To: Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
        LABBE Corentin <clabbe.montjoie@gmail.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org, Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796833445; l=2898;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=x1V5Cplgk6oM54584rAoHfzRqOxdGuU7nXYJ1b/zeUY=;
 b=Ep2x8s3RloSsn/UCyKPs+Vvm7+ry4NwRzCzthfHj1r4h3xiymQixaC2Djqw4sgBrlL3g5tp3M
 jphQNUr9RjUCBFtH/+kgFOj2vubd9VVhqRWRUifyrXrTEFn7FawYBjp
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfXxyW+F5yKI9NF
 NpFKYMXoc2PDsxXskDNSFlLLZ4LN9UKJdnm+95fqLijasBqRBulsx6kdFG/OBaZaroE6QcWP7+G
 PJs41LPEgCDDTs8xuWhLTarFnhITx7I=
X-Proofpoint-ORIG-GUID: vYR4eDYbnUXs2xWk8I22b08jydQBhfC2
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b1980aa cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=JFnM3iXa2wOsvS8eYykA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: vYR4eDYbnUXs2xWk8I22b08jydQBhfC2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX4Sq8ydOYIfEa
 +14GZpmVyr5uaSqa/IfIv2IqS33+t/LrVnw2ejgBR/4Lp2rMeTbQ+a9VrxDBGNnoXreSrCl+Egf
 nUdfZrhXmLEYPXcFza8SjfX4CHRN/++rJq02n6828YIImq0GBRdAzyCsZnHC6YWJMm4Z9wrn4Ba
 7yvFD6zSZfqSpPQrAMqMchyB4d0wd+w68tQkosa3gY/JlGji35d1pHKPGkt2X54hKLmfnoXE6at
 xmZMETTXLOiH7/Utadmz1BlfUXW1lEX6wVRKU/fH2+UW79y2sQvderyAV63U8HxWSD759f47g/j
 JnMNjjQEL3W0UTjOSTkyXRftbBuuJ8aCZWPRo3jV111S25sQqxxOmr+F3g3l+P3bOegGYdZZNBs
 8FHIlJmyyOXHRfJYoT4g67uqTSdgpcXl2CYgzlqBkzK8Zl76KYaHwaCmdsfKQuavu5ZRjJPk+VG
 bvkgzr+Bb/dq0L2wBFw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090061

sg_nents_for_len() returns -EINVAL when the destination scatterlist
cannot cover req->cryptlen. The skcipher request handler negates this
negative value and returns +EINVAL to its asynchronous caller instead
of reporting a failed request.

Return the negative error unchanged, as the source-list check already
does. This fixes the internal completion status for a short destination;
normal selftest vectors do not exercise this error path.

Prepared with assistance from OpenAI Codex.

Fixes: 4fa9948ca5bf ("crypto: qce - check return value of sg_nents_for_len")
Link: https://lore.kernel.org/all/sashiko-outbox-242397@kernel.org/
Cc: stable@vger.kernel.org # v4.5+
Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
---
This fixes a pre-existing error path noticed by Sashiko while reviewing
the QCE skcipher DMA-bound patch. When the destination scatterlist does
not cover req->cryptlen, sg_nents_for_len() returns -EINVAL. Negating
that value in the request handler changes the failure into +EINVAL.
Return the error unchanged, as the source coverage check already does.

The error was introduced by 4fa9948ca5bf, first released in v4.5. The
patch includes the corresponding Fixes tag and a stable Cc. It applies
directly to next-20261208, 9506959bd8b3.

Testing:
- Tested on Kaanapali MTP (SM8850 revision 2.0). Probe observed internal
  completion statuses of -22 with the fix and +22 without it. The public
  entry returned -22 in both experiments.
- The standalone patch builds with W=1 on next-20261208 without
  compiler warnings or errors. Checkpatch --strict passes.
- The normal full-selftest vectors passed with and without this error
  path correction, so it is submitted independently of those fixes.

Review report:
https://lore.kernel.org/all/sashiko-outbox-242397@kernel.org/

OpenAI Codex assisted with the history check, source/error-path review
and message preparation. The prompts requested a standalone correction
of the reviewed errno defect with accurate provenance and testing
claims. Hardware testing was performed by the submitter.
---
 drivers/crypto/qce/skcipher.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/qce/skcipher.c b/drivers/crypto/qce/skcipher.c
index 79f764429edc469a4f06319b0113afefc96a5ae1..7e09ef011c1b73d4acf8dfa1affa1b9e55d8263d 100644
--- a/drivers/crypto/qce/skcipher.c
+++ b/drivers/crypto/qce/skcipher.c
@@ -94,7 +94,7 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
 	}
 	if (rctx->dst_nents < 0) {
 		dev_err(qce->dev, "Invalid numbers of dst SG.\n");
-		return -rctx->dst_nents;
+		return rctx->dst_nents;
 	}
 
 	rctx->dst_nents += 1;

---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-qce-sg-errno-e4cd06527ebc

Best regards,
-- 
Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

