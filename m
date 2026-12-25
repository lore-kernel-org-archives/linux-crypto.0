Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.78.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798203195;
	b=OPYcem15r6fcg2/QnMJ9/kOM+ng9Z9M9fUJTIv6565sTQK6DEmGfU6VylqzqzVZq3VzY
	 +UgOQ3y7p3qOGqqdAq0o4j/QHbAGnm/+rwgGpJB4Oa7RJnNNglMwbd4gFchW+r+N1qmtd
	 DGKgW4kt9AEI5BHJcN1Qb67C4jpL4Ap29HdaodcY8IW76CLfqaRGqGSfdsE0WD3j6FCfX
	 DD2ffbV8IIrsNHuuyCe8W3UtNPpv/Jomg9OXyOCPwZVs8m31ZVu1Y8oyqqzXB8hhd/j7M
	 kweglF0obyGyfgPdJgzpXaJC91uVyAR+vqY1BEtYXHk8Hr2EdVTawmdvn0NrYLEXCxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798203195;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fr278bwnVnROQGyiaulHFgE5kTxW9fRdBgmWVzUxByE=;
	b=s7tA060BnwM6KvO8boEhFhw4ARJum/dA5FJry8jxro1WMss/Y6npARuGf6Ez1A7hkytv
	 pxdtCb+YpGDI/Gpko8nSq5Mltd13zFWfCKl+RywKuKhSOtNLK/2rqBRTzJYLMbO29y1pY
	 HuwWGTtFrxcnmz4zdaFYrcAvuC8zPTopmlZytZ2RNtt650gV7p877AgLAGCuqLFN9lUf6
	 rIk4QG+xygEcf080wUtN436VI2rdmsRJqFaT6ncKGcSn3/sU7ereNGFy40uwVBJj3KGbO
	 1W76iHbj8rvyp7Ba4dX9mi53CsEZxgAZsGehuTHXrHV7ENTPT57hU9DzTQL4GOjNyIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=SPIOvQ6A;
	arc=none smtp.remote-ip=77.75.78.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.78.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9054606A31A;
	Fri, 25 Dec 2026 12:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9054606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=SPIOvQ6A
Received: from email.seznam.cz
	by smtpc-mxd-6bbcf5698-nhqn5
	(smtpc-mxd-6bbcf5698-nhqn5 [2a02:598:64:8a00::1000:a12])
	id 0a646726f490d58c0aeae93e;
	Fri, 25 Dec 2026 13:52:37 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1798203157; bh=fr278bwnVnROQGyiaulHFgE5kTxW9fRdBgmWVzUxByE=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=SPIOvQ6AcHxbEuZGaxgRSDFspt0XerOweUqMHxjGmx+VkmU2l3KOz4wAeOvIxtCq3
	 cASgmTKNEH5ZyCvtiEMxg0rXGHaNpsbcNqEuer1g7TcD4+zbRcQ/iHC/IhY+IqTHiK
	 y/TGGq9Yc1qZStzZdJznVysua8TaB5rm8PY8Aeh4SUSzCkV9SBb5k5i92a+uEb565t
	 ZeaCioSEwHpr2X3g/fq1w3N9NuYFYVDXKmUryRLUdBzPdD3zdIIhEVnBbhSJn7a6u/
	 R6KFa+l1A2v/rgk1L/Vs2fTDuZKaSRbcT8oK6obUEVJZ6BdCRBlwRfKRBRlYpAUDWM
	 bNHRyf3FHurkg==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-5dfd47847-bx6cb (szn-email-smtpd/2.1.9) with ESMTPSA
	id 540184c9-6ae6-4d07-8aa6-3c18aba700bd;
	Fri, 25 Dec 2026 13:51:40 +0100
From: Tomas Paukrt <tomaspaukrt@email.cz>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Tomas Paukrt <tomaspaukrt@email.cz>,
	Eric Biggers <ebiggers@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Radu Solea <radu.solea@nxp.com>,
	Franck LENORMAND <franck.lenormand@nxp.com>,
	Leonard Crestez <cdleonard@gmail.com>,
	Marek Vasut <marex@denx.de>,
	linux-crypto@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 2/6] crypto: mxs-dcp - Do not submit an empty bounce buffer
Date: Fri, 25 Dec 2026 13:48:33 +0100
Message-ID: <20261225124926.3025114-3-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225124926.3025114-1-tomaspaukrt@email.cz>
References: <20261225124926.3025114-1-tomaspaukrt@email.cz>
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

The data of an AES request is copied to the bounce buffer, which is
submitted when it is full, at the last entry of the scatterlist or when
the length of the request has been reached. If the length of a request
is a multiple of the size of the bounce buffer and the data ends at the
end of a scatterlist entry that is not the last one, the full buffer is
submitted first and then the empty buffer once more for the next entry.

The transfer of zero length sets last_out_len to zero. The CBC
completion path then subtracts AES_BLOCK_SIZE from this unsigned value
when updating the IV, so the IV is copied from in front of the bounce
buffer and the request returns a wrong output IV.

Submit the bounce buffer only if it contains data.

Fixes: fadd7a6e616b ("crypto: mxs-dcp - Fix AES issues")
Cc: stable@vger.kernel.org
Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/crypto/mxs-dcp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
index ac021eccf051..d1d32a83056a 100644
--- a/drivers/crypto/mxs-dcp.c
+++ b/drivers/crypto/mxs-dcp.c
@@ -339,8 +339,8 @@ static int mxs_dcp_aes_block_crypt(struct crypto_async_request *arq)
 			 * If we filled the buffer or this is the last SG,
 			 * submit the buffer.
 			 */
-			if (actx->fill == out_off || sg_is_last(src) ||
-			    limit_hit) {
+			if (actx->fill && (actx->fill == out_off ||
+					   sg_is_last(src) || limit_hit)) {
 				ret = mxs_dcp_run_aes(actx, req, init);
 				if (ret)
 					return ret;
-- 
2.43.0

