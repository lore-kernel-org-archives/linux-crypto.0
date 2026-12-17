Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514250;
	b=COedUXjYLKdPNHgMJCZicdS9RuVPSm96Yfd9Qc6yqXt/NrWdjE/IOqZ2E3i54NJ5IdC/
	 pxhSnoJSz/1fKNB+iiaWbkwBSkl04y/2Ig8E9BN2NaUpCcpBbiondsXZKCKVe0Xw88u7f
	 4gfPG6lenIisPS+Jv31ktmYpHbXmLxULcZ7XikWqLxi8gYD5FFNkymT7Aoq7HPPTu25ds
	 hQ20vdcYLKyzmasLEqND7JJnNbPw+49Z/XSdx3zq/2FnO0TU6yoWFVOtl0wrWP9LPcDfH
	 7C58iXVtK0UVPdPLBMxtPayTVB+Fomkuws6MXGjhv+Ny3XEzAnKVrWKJSir1XfkKwTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514250;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vqxL/f7lKXTLa0ki4hUaMP0uhI3UFABJURbUQ0yz3XE=;
	b=0XWr0DgtH4P9kUP3PAinbJfFzI/jrebJrteIXSP6/02XhHKoUo7FXKZ9n3ldZYyJO0Sr
	 691NoGNlnywrOB0qr7G6VlfUiBWY0E1BpnZvPWhP2bY1pM6v3/wSpz66fF01pUOTrMnWT
	 8kIC9T4IRfcYv18lUVtBi7KX0EdmP5b0aPHjwO7issu9I4lngzwB8UbB6S9aiYSGcRhqT
	 Qh3N86ttckRv9eo6neofPqTnzsH72HTgySWLM4nkahwZvRkjiaJn3x4A8SyoLInCDSPlk
	 TIqVi/ZVlmIalG5qwwmpTxOMRMGHiXNtIuTh2m+3jTMjhjQXBSVkRtt25s/NgSZDYow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDEDF606A31D;
	Thu, 17 Dec 2026 13:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDEDF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 0d439b80fa1e11f19a56ed5b684f684d-20261217
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_TXT, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_PRE_RE, HR_SJ_WS, HR_TO_COUNT
	HR_TO_DOMAIN_COUNT, HR_TO_NAME, IP_UNTRUSTED, SRC_UNTRUSTED, IP_UNFAMILIAR
	SRC_UNFAMILIAR, SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED
	SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS, CIE_BAD, CIE_GOOD_SPF
	CIE_UNKNOWN, GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_GOOD
	ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:cd7c85b1-73ae-40b5-8b08-3f57ccd8860a,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:cd7c85b1-73ae-40b5-8b08-3f57ccd8860a,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:3b511ae6b598c534e8d76ddb6c6d6513,BulkI
	D:2612171419452MN9J9UD,BulkQuantity:1,SF:17|19|64|66|78|80|81|82|83|102|12
	7|153|841|850|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:ni
	l,RT:nil,Bulk:40,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,
	DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 0d439b80fa1e11f19a56ed5b684f684d-20261217
X-User: maguicai@kylinos.cn
Received: from localhost.localdomain [(106.47.123.78)] by mailgw.kylinos.cn
	(envelope-from <maguicai@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 15537349; Thu, 17 Dec 2026 21:30:40 +0800
From: Guicai Ma <maguicai@kylinos.cn>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: Guicai Ma <maguicai@kylinos.cn>,
	"David S . Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] crypto: af_alg - set ctx->more while sendmsg is in progress
Date: Thu, 17 Dec 2026 08:30:37 -0500
Message-ID: <20261217133037.2983174-1-maguicai@kylinos.cn>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <ayN-6ZXLpfkcHIUp@gondor.apana.org.au>
References: <20261207133609.1453470-1-maguicai@kylinos.cn> <20261207133609.1453470-2-maguicai@kylinos.cn> <ayN-6ZXLpfkcHIUp@gondor.apana.org.au>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Thu, Dec 17, 2026 at 02:19:21PM +0800, Herbert Xu wrote:
> On Mon, Dec 07, 2026 at 09:36:08PM +0800, Guicai Ma wrote:
> >
> > diff --git a/crypto/af_alg.c b/crypto/af_alg.c
> > index 097e20abc9871..6d08c0bb677a2 100644
> > --- a/crypto/af_alg.c
> > +++ b/crypto/af_alg.c
> > @@ -1020,6 +1020,8 @@ int af_alg_sendmsg(struct socket *sock, struct msghdr *msg, size_t size,
> >  			current->comm);
> >  	}
> >  	ctx->init = true;
> > +	if (size)
> > +		ctx->more = true;
> 
> Will this cause ctx->more to be set in case of an error?
> 
> I don't think we should do that.

Good catch.  If an error occurs before any bytes are copied (e.g.
-EFAULT or -ENOMEM on the first page), ctx->more stays set even though
sendmsg() returns an error.

I'll send a v2 that only sets ctx->more = true once copied > 0 (before
af_alg_wait_for_wmem() and on early exit with remaining bytes, where
sendmsg() returns a short write rather than an error), leaving ctx->more
unchanged on errors before any bytes are copied.

Thanks,
Guicai
