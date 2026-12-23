Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063016;
	b=2Cp1dAWeb9AnSXBMX0d5emsZIqq4Td/51IQCMqzweyxenzM/wqKE6dRMjKU1034UGXWx
	 iYV8LUCV5OQA+uzu+xBrLKq+P5aHvivtUBkrZ5rBswPaEJJru21d/zRWAi9BzbTEK+4hf
	 QRI0caUTOhPpibc751k2pggTh9P8ua6NK/RKtRLCk/65G3Lq2IbMQ8MKc6gE8A+1ssWw7
	 KEkOdCmDeepXqS3RxKjF3nC4tG2zzt9pWtOKshxZFIX1+9T2DvQGuZtrpRs8DAyeXI+S1
	 9OGPUvZVUkal44PC9C+5JmzwmLBxGd50IVJlrUQUVm42Kp6+AW6G7DsWLyWGipfgjmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063016;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=F9S4H2CxgjNPtoQf1vrDeii39V41RlecfQC8xVspieY=;
	b=m/2vLgY6qB/Frqz1xqku+2lybH8NyBYMQCLJi8chEVxXT3/ls40levOkuDXvwTb0hhRM
	 A7zyEScZLITUHN8PFPsSNysPAyItC91KplioS2b3fF2MRwyHD3FXSxXf75Sj2OfXghCSL
	 Z/a/JoeMwOpfBQPM3niEJV45sxdXvKPDs4uJ9oaLncuI4nKYTCYQPggralRdBbmtxij05
	 LP7tYZPhlFEyduzU/9KvV+r4rnn3+uQ8ga0vd7wR6BQFNZIGEmbW4B+xeoIRO7APZLsu8
	 joaGIM6n9D9g3y3ndJlymCKpVmRs8Aw93b1KwMlvgL/yMf0aR8N/7fP018uk/aETV5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xypntn5k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F5D7606A31A;
	Wed, 23 Dec 2026 21:56:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xypntn5k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A30501F000D9;
	Wed, 23 Dec 2026 21:56:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798063015;
	bh=F9S4H2CxgjNPtoQf1vrDeii39V41RlecfQC8xVspieY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Xypntn5kbU4+atnMC/8haRSbucMGAGAl4WXr431y3sKiAnb6uli021U+t+/YY8C+y
	 B8pzWU1TVIP6w9XD6bQl9F3c0IN51pwhzIShXB8y+dohiOYsr46zn4GKguPoSLGZ7f
	 DeyYvyWhjNn5vym/JvwtmwX1kH3abHcbVtc1uCd3R2Uu54RNqscLn0eO+C4fJ4Uf4c
	 5MoYh0KBNRnhihkwLbvzIPc81ib8959shE4La8wWtVpLBrGl2/0J65nEz8vLIm0x3f
	 2j7J4Rj79FWg/I8XuI+3AOKzhDm+emSEvt7ddFRIAC6FpOHgfY/YWJTWvAqT96gJfp
	 hpqotAptUQTLg==
Date: Wed, 23 Dec 2026 13:56:54 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Ruofan Zhu <zhuzhuzhuzai@gmail.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Ard Biesheuvel <ardb@kernel.org>
Subject: Re: [PATCH] crypto: af_alg: reject partial skcipher requests without
 export state
Message-ID: <20261223215654.GA2007@quark>
References: <20261223170155.75778-1-zhuruofan.zrf@alibaba-inc.com>
 <sashiko-outbox-286459@kernel.org>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-286459@kernel.org>

On Wed, Dec 23, 2026 at 05:12:30PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Critical]
> Won't rejecting statesize == 0 break streaming and multi-chunk AF_ALG
> operations for every skcipher in the kernel?

Yep.

The current code is very confusing because the skcipher API tries to
pretend like CRYPTO_SKCIPHER_REQ_NOTFINAL actually does something, when
in fact it was only ever implemented for ARC4 which has now been
removed.

I am planning to remove the unused lskcipher and skcipher
statesize/export/import support, which will help clear this up.

After that AF_ALG should just do what it should have done in the first
place: special case cbc, ctr, and ecb to allow incremental operations
for those for backwards compatibility, and reject them for all the other
algorithms where they have never worked.

- Eric
