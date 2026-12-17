Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506034;
	b=rdSESOLeCxVB7/PRM2amqi4jhV/ZQ94+l7P1gDSMIkYjtwsuo2v/JjrH1TvMKjlJTDtb
	 2mvXlEDFUr8v5gWawlRLKbZuRQAvEnnEO/NrqYtb5gcJZ22W9IS0z8TVpSqMltEGk1F+m
	 UZ6Oak/5FM/YtmXNlnvVsg6uDT7gXPeulIKrCCz3XHwvS6TctS7sQBa5Mm6fhuD4gU847
	 dIudKRMsdCepwHnKnvxOjnQBbG7x000fWUUd+DuNsKquSDtVj0DXqcvlXvio8jQnbhhI1
	 +6ym/GtstrPLIhmRyeGoFeIUCveOJzrpqouvvNxgGREnNXgQr590KFQh3jcQ8wPZ/ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506034;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=oWOnqWFId1VpatqMiNRMsblrDWrBnMtXbeKzoSPfMRM=;
	b=KnZw71nZ4tJKbRbo+bqhl7nRC/Yz2Qmgzs1GjpEg9UyYXkhZNBxdjUSe5B4SN1Ri5yo8
	 LNzwI/eNPOTp/h7yHzIayPJkxPRlvf6mZYmDOTIv1tAxT+fK/xQjSkHkwAHBdGjRpaj4B
	 UlGwQDeVMjIc9uKaslfeMafJyQ5pze3T3rPMHhra7Flc09QGLRHg/EZAHmp1HfmG9Cb/f
	 CH58sp2gP7jc4aJQvSN/cNNT967W4sDSYfcJrIs2j7+mfc2PUP6Ax4CF5rbtXQXFtY3HK
	 +xujWNgmT1AHfK90eGXkNbFg3fIV2nh+FuDVMygY9FxpBlstANtMcq4U53cLFZiTWUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=rRgMsQD0;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE32606A68B;
	Thu, 17 Dec 2026 11:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEE32606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=rRgMsQD0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=Content-Type:MIME-Version:Message-ID:Subject:
	To:From:Date:cc:to:subject:message-id:date:from:content-type:in-reply-to:
	references:reply-to; bh=oWOnqWFId1VpatqMiNRMsblrDWrBnMtXbeKzoSPfMRM=; b=rRgMs
	QD03wZMQWKS71BPfbBFyNw/0GnXjSOBxQKRdxyqqZQtYnLO3ThCp0MypefEZtD3qaLgfG2JxlQvmr
	dXJ5eHGLGmiwCYkMursKeMoZZelWHa02yvF4+QozZ91UJoFwhIGdo9/B8YMW/JymZBbfgZCNqB9Y0
	MJl5Sj6+sN5cy+SPVMkjzJYeftV88TlotB34FuC+cHva+GNXD1DgyCquTpVFhUBZrvzqv6ylLkyJ1
	E5b0lztDsW9dmJMvQJDdqZZ6NiXYKAp8kY5KWrhyb9SENTHpcJoRp+erPE5c0fR00oWNue06Ch6Lh
	H8njtUZiWgY1KRRS/8QgktUbK9XPA==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xe9Qf-0000000AId1-45mN;
	Thu, 17 Dec 2026 19:13:47 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 19:13:45 +0800
Date: Thu, 17 Dec 2026 19:13:45 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Linus Torvalds <torvalds@linux-foundation.org>,
	"David S. Miller" <davem@davemloft.net>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Crypto Mailing List <linux-crypto@vger.kernel.org>
Subject: [GIT PULL] Crypto Fixes for 7.4
Message-ID: <ayPD6Wba0ZHhvjri@gondor.apana.org.au>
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

Hi Linus:

The following changes since commit 26ca5f34841f0a86d0883664a1c13be89a01d351:

  crypto: ccp - Make usage of sev_cmd_mutex more granular (2026-11-04 13:46:50 +0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/herbert/crypto-2.6 tags/v7.4-p3

for you to fetch changes up to 703737c39ee5d84dd9ba67d3f617bed948be2d1f:

  crypto: nx - Fix double of_node_put() in find_nx_device_tree() (2026-12-11 20:05:24 +0800)

----------------------------------------------------------------
This push fixes the following issues:

- Fix double of_node_put in nx.
- Only set cache control when device supports it in iaa.
----------------------------------------------------------------

Fei Yu (1):
      crypto: iaa - Only set cache control when the device supports it

Zijie Zhao (1):
      crypto: nx - Fix double of_node_put() in find_nx_device_tree()

 drivers/crypto/intel/iaa/iaa_crypto.h      |  3 +++
 drivers/crypto/intel/iaa/iaa_crypto_main.c | 16 +++++++++++++---
 drivers/crypto/nx/nx-common-powernv.c      |  5 +----
 3 files changed, 17 insertions(+), 7 deletions(-)

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
