Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238254;
	b=vr1sr0vgx81pJ4VC3OcXWv9vRNHKYSmh7HWqyhVsf2WJuDc7rqo/BsxT1G+AVD+UJpgp
	 BXbZzKRS19BP1HKVaCiAqbzmRTBmqnxGKoU2luDkFUW9tamff7yGm8o1/xqZ0IaH2SWJr
	 7rUFNBEhlw+2fertIN2wVlTeuJSL9tAVm5za0B8yOPg+8W0MK6Zwt1zlvHWt4PMXM/j6l
	 UKXvX5/o5IG6CUBuqA5KKBNiPDYwU7qtcH5hjJbHvsB63rYO2/kpRisBStqxAN7wOC/Xf
	 AloHcEB4NsZMU07uewrxXTr6aUgWIghs8odJwqpWOux9kwyg6QqHoE83SGwF3W5mVjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238254;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=ydQMPDfJ6BJvDEel/V+Z+RNviVZqYJvqyVcowj9S03g=;
	b=N2+QNWn0dZYb0/eIlT1CNLhy3ruYjhtClk7pUDdLKdD3RvDJUH8yXw/rRfi8AMGdOLts
	 uTLdSzttHOQBAWMHMCKP1sVHepJ+Ff1jmaOXWWQdiNM3arf99hQH+pSTZc1GhJVzIEzt9
	 jDKojMTWVI+EdToZkcQ3Ylryo0oYx9x41Vgd7+RshcwJVhmJtowEBWih8SHWbUh5LH0ji
	 8BhIJihcUz1a7y5OCTGyc2ufeY6JHi/7Y7etAZ1YmXKcXhCMLQ1J2hi2JLA7naCgYyrPu
	 cpkEFXLFAKLhbHDifSUMptSrXwxThj3W3ZkIo8R4E8UzicfJCVV1AqTPrQS/nPHMdSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L82sInIO;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F096606A31D;
	Mon, 14 Dec 2026 08:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F096606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L82sInIO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=ydQMPDfJ6BJvDEel/V+Z+RNviVZqYJvqyVcowj9S03g=; b=L82sInIO2RR1kZRM7UNLpFdqwI
	HAONnKEd8tHWr0q0I6cGvdVdk/qKxn6QKUANewFQq7Jd6iksTkCwKwgqlBDCrby9Z1kyJbshF7x8/
	aNJjHd3Y7tSgirliWseRdu+tBOrkKdcdb10Az2In0r5j6s6krusb11KZJZhrVS5xjvu7JtsciT3TQ
	5L9huGn+RESPi0UvGoL5vad4BUn/VISkHxOvwuqqUnFXkuxSWA4J8x1I1jFElbYo5vlovXNOxtCJ7
	qSqpBMUAvE4G7VCIvrzOSegA16XvdD+JrvfwAnnYL6QE9KurOEax97I+dSfEmN1SdXypxiGQLAAME
	2rXR7DqQ==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1ll-00000006lTi-1vSC;
	Mon, 14 Dec 2026 08:50:53 +0000
Date: Mon, 14 Dec 2026 00:50:53 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Eric Biggers <ebiggers@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	linux-integrity@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org, Dan Carpenter <dan@pereq.eu>
Subject: Re: [PATCH] lib, integrity: Move digsig.c into security/integrity/
Message-ID: <ax-t7ddcpvIGnyAO@infradead.org>
References: <20261208231336.1002897-1-ebiggers@kernel.org>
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
In-Reply-To: <20261208231336.1002897-1-ebiggers@kernel.org>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Tue, Dec 08, 2026 at 11:13:05PM +0000, Eric Biggers wrote:
> The unowned file lib/digsig.c presents itself as a generic digital
> signature verification library.  However, it's actually an
> implementation of the IMA/EVM-specific obsolete v1 IMA/EVM signature
> format.  It is a high-level keyring consumer (not something that belongs
> in lib/crypto/), and it uses hardcoded SHA-1 hashing and a bespoke
> implementation of RSA PKCS#1 v1.5 on top of the MPI library.  (Note that
> both of these algorithms are obsolete.)

Yes, please!

Acked-by: Christoph Hellwig <hch@lst.de>

