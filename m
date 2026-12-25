Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798171750;
	b=qvF9JSzAsgeRSkeZNgLslJb29pH+o1BaBNYoroF8jL1odtcOM7XDudbw3zXOoHKH0jBY
	 QqdK3m0Zq95Av9cKZZ0chprRjw2uE+WQ51aS8hNHB0HvF7ELGB86NleJjhYXhQqUm47rA
	 7NW7UCYTb31QQo/U3Kek5/yX44k6p3+fhub09pgkVN3H5u/LZJ+Ov/0yf/puylJVLzl9q
	 FzGi8ZlJxJjthhWCwb92Bp+e9KBQYau2RbEXdl+OU5gNaulGfLrAfb0rrTjZtj0ef7WKd
	 PVtgP5Ozdby8JfkBcobxR5c+ROKw6fQFustelRkYnWEoVBt3QW3jxgjAEQJsy+WE9xA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798171750;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=fO9ZXc1eGsoPw9HpaN/FL5tzCR8XNnOP+PlhgSICf14=;
	b=DPaEddDGCqZQjJCO6Jg3pdAUV9DA69K+ESpRTzSpF3LOdXcmoH3vSW6Srj8y8wUDBxci
	 xiPNhsCmYjiQPVE8xOKEpJt2PJDSmt4KynSeEz/E48WAc5Dev2Zia24H3cMqIPFWgsLjT
	 KJtc2O0ZgfgvILEZlFt3dINNHmm5gXQFvBCCLCv8V6S0a9xKcZJKD8/eiE8lSmD8tche2
	 S8rPafLisx03MAx86XvQNcc5IhS+sT2RcKvcJulTZI8YxCkP7/EJQL/uifExM/18zXQQJ
	 LeDf9n/pSTtR+pdZXg/RO5xDyZ/z/teFcq5s2qZOUsOZVwiRb3wT/qgmk1d4J+BuhZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=DrDoAEQR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB5F6606A31A
	for <linux-crypto@vger.kernel.org>; Fri, 25 Dec 2026 04:09:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB5F6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=DrDoAEQR
ARC-Seal: i=1; a=rsa-sha256; t=1798171735; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=kAJIAzdgj+eM7DFUbxxCXjEy+743LWnusst4YqBajtTXwAXXl05OQVsQdS3ASXDvmqsSO4kp/61fzChJh8cli1bmhbMTGbgZFSm/tMsyoT75unarcBFJST5di2A39r6lORBbgAIBHF3gRJ3Ugiuly3M0RyxrDzPiRAy4Ke095fI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798171735; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=fO9ZXc1eGsoPw9HpaN/FL5tzCR8XNnOP+PlhgSICf14=; 
	b=NaRHsEsuxossqs7/I++E9Ku2YO7e2DvBoldkYXSlXghNHV5AHsswtEca2c/19JmqcCUID9YO39bLJDvCYHF8NxALSQLw2cI8UMqGB0EbmfysF1wZzvASl+pnPCeZuC20cvnQVX0Jdsx98SZCUDAgnyoJ6D0kRIcIpRbJoVZjTpY=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=DrDoAEQRC2pbZHHaurdUUzNts240NRIprnXMrZ8rkZIsdAlEp1X13SPwz7guhf14P0G/mU/2Zn4hX6eYpbbXHE68qTqmsWj6LCFbIyC7EddXocmnpurAvT/IMIRp6BkkDIduWNWhW5C457Gzhp6rAbygMR1CRtZWhMe7fyjxvRQ=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=fO9ZXc1eGsoPw9HpaN/FL5tzCR8XNnOP+PlhgSICf14=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798171734254168.94886738115417;
	Thu, 24 Dec 2026 20:08:54 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Ruofan Zhu <zhuzhuzhuzai@gmail.com>,
	Forest Huang <foresthhys@163.com>
Subject: Re: [PATCH 1/6] crypto: cbc - Convert from lskcipher back to skcipher
Date: Thu, 24 Dec 2026 20:08:45 -0800
Message-ID: <20261225040850.29649-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223230218.34649-2-ebiggers@kernel.org>
References: <20261223230218.34649-1-ebiggers@kernel.org> <20261223230218.34649-2-ebiggers@kernel.org>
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
X-ZohoMailClient: External

On Wed, Dec 23, 2026 at 03:02:13PM -0800, Eric Biggers wrote:
> That is,
> revert the changes to cbc.c from commit 705b52fef3c7 ("crypto: cbc -
> Convert from skcipher to lskcipher"), commit 0ae4dcc1ebf6 ("crypto:
> skcipher - Add internal state support"), and commit 69fba378edca
> ("crypto: cbc - Ensure statesize is zero").

The revert looks clean. There are no lskcipher references left in cbc.c.

I tested all the patches together. The self-tests passed on arm64. I
compared cbc() and ecb() output through AF_ALG. It was the same with and
without the patches. I also built the crypto code for arm64, x86_64,
s390, arm and powerpc. There were no errors.

Reviewed-by: Laveesh Bansal <laveeshb@laveeshbansal.com>
Tested-by: Laveesh Bansal <laveeshb@laveeshbansal.com> # arm64

Thanks
Laveesh
