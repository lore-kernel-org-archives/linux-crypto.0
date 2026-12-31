Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709788;
	b=VrYX/XHn6IM4Agmusr76nIuz+OccGUJ2u+kdfKvzdLUE4iMF2/+1GkUiP9ft9Njwxrk7
	 muX5mpGX4l04q2swnCaPL+RcerTgdGieUcetdSEGtJCQEL9ON1TeR05XQIdLm14SAmc0v
	 8ZQb23zoei6rtQof92ttZy6ilKKjn9VKCd5ncBjRHK8glsRVipU+i/hd4EXyj9wdpS0q7
	 b31gG2Re6sauD/IzwJAcYgKyh7Y1gZF7ki8DbJemdJJtNEm/TUall1E7Nq8zeg/cvKd0o
	 nw5rUOSYi3R5JXJ+s9ep7jJZNIielTr5fL4L0S3OSY3R6RAuez/0i+JENJjDedhsP1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709788;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RgACOu/83A+X51k+cFK0dDVz4FIEHCMkND/O5QDSyc4=;
	b=IKPQy9WJcl3rkuz3Bt3qP4m6QbzJUBsdiv2vBcYT1QDmMfNNUarKcOYztqKUizXDsJj7
	 IwbIaZk96jbXVgDbhLz6M971bYLMFxZrb7qEHssDJF7fMXhzVpclBlrcn7SA1tGDuHGbp
	 1TGdRfiWUGM5gnsGyFxuvpvfahMSCUDB9Zf2BcXbn2TA+IaWWF6QrAMLn4isxl6iev1a4
	 ExUBiIv16UavIKY4c7tyvKF4BFzAiTTq1yDehvFE0WtmkfDbTaQln51cioY8iCzzQ8hrm
	 tsZ37bg2a7hUVI7ibG0HfU31rkIMlbKNaYmCzKtjp7pjZ9xfJ9oYdW7vuR/mtkyxDwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C726B606A689;
	Thu, 31 Dec 2026 09:36:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C726B606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 9c92ca9204fd11f29a56ed5b684f684d-20261231
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:a4746a43-8ec9-432c-b635-bae1c7a342e8,IP:20,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:20
X-CID-INFO: VERSION:1.3.19,REQID:a4746a43-8ec9-432c-b635-bae1c7a342e8,IP:20,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:20
X-CID-META: VersionHash:7db8b62,CLOUDID:d65fc930e3d968f8989a312484964ba2,BulkI
	D:2612311736133FDVYHD2,BulkQuantity:0,SF:17|19|66|78|81|82|83|102|127|136|
	153|850|865|898,TC:nil,Content:0|15|50|99,EDM:-3|-100,IP:-2,URL:0,File:nil
	,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,
	DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 9c92ca9204fd11f29a56ed5b684f684d-20261231
X-User: maguicai@kylinos.cn
Received: from localhost.localdomain [(36.106.123.253)] by mailgw.kylinos.cn
	(envelope-from <maguicai@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1642601735; Thu, 31 Dec 2026 17:36:10 +0800
From: Guicai Ma <maguicai@kylinos.cn>
To: "R. A. Yin" <ryingp@gmail.com>
Cc: David Howells <dhowells@redhat.com>,
	Lukas Wunner <lukas@wunner.de>,
	Ignat Korchagin <ignat@linux.win>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org
Subject: Re: [PATCH] pkcs7: Fix out-of-bounds read of indefinite length certificates
Date: Thu, 31 Dec 2026 04:36:07 -0500
Message-ID: <20261231093607.945029-1-maguicai@kylinos.cn>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261230202921.2932-1-ryingp@gmail.com>
References: <20261230202921.2932-1-ryingp@gmail.com>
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

On Wed, Dec 30, 2026 at 12:29:21 -0800, R. A. Yin wrote:
> Drop the adjustment.  Well-formed indefinite length certificates are
> still accepted, as the length already covers them.

In lib/asn1_decoder.c, the constructed-type end ops subtract the 2-byte
EOC from len.  pkcs7.asn1 matches Certificate as ANY, and the ANY path
takes len from asn1_find_indefinite_length(), which leaves the EOC in
len.  No other callback under crypto/asymmetric_keys/ adds 2 bytes for
the EOC.

Tested on arm64 KVM (KASAN, UBSAN, PROVE_LOCKING, PKCS7_TEST_KEY), base
v7.4-22502-g19ccdec18fd37, using add_key("pkcs7_test", ...).  The
malformed message ends with an indefinite-length certificate missing
its signature; the unpatched kernel hits the 1-byte slab-out-of-bounds
read in asn1_ber_decoder() via x509_cert_parse().  With the patch,
add_key() returns -EBADMSG, and no KASAN, UBSAN or lockdep warnings
appear.  Signed messages with a self-signed certificate, in definite
and indefinite length forms, still pass pkcs7_verify() and stop at
-ENOKEY in the trust lookup.

Reviewed-by: Guicai Ma <maguicai@kylinos.cn>
Tested-by: Guicai Ma <maguicai@kylinos.cn>
