Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463836;
	b=re1hDT2KFjHF7EEqKSJJyiKWiX0V0sTcdb/R5yZGFaBrldu4yecKGHCDOip/svjz+hnv
	 rPdE9Xn49/Bcb748p0RSdgI3WXukFopGJtEe5yvrfNxHkoikeaAYirqZnjREnnlIxrnS2
	 5qItkyrCcNkor1mqPEoZZBPP0MM3T+eOjAnee0qD8p85JpVoqe1jy1QAC9rQMQYlmKgQR
	 /AcNDD8Cz1EdsRvOxE8BrzXY3e0HNNlhc4n3zn/4Ff+ymEK63a4XQtO2lkH19GXV1QOWU
	 TIB48odI54m1JiyLrqqYqxC9r696zH5uLGaISVaTptqsoPMW00A0cOrfcVcclkQtm3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463836;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kmrqnzvrGy1kkYWHvmrEndNSe5EwbVpn7tj0Are7IDg=;
	b=hebCSrGFl2XNtHGatIB2ARfrskLkcWQEJv6ggQzCX+iTNCdAX2XH0KsI0uaUdTPnO7HD
	 fYlxULXGItqOIB08O0I5+86I0Gy6jI6spS2eOJDnmZGKarEDsyQpm5AlMQW8Q2DXjHqQA
	 oob8Eme8hGawx3iHbgWl+Wgt1dB2VLJ1rQaP0TRD7JzHugFvZRb8zxSNOA1urNQo1RoHF
	 SEDNvthtZnbBxs5ZHhSOfloFFoQQkP7DILmimGzEK7k6FCvvA9xwQ80nAcfW3avOzImGf
	 N7y5MKUSttVmidSpMRh/sMEyep0IsJqHR5M1xRI3hJ45tKU2+DaUvrPk/x6k2iy708g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JjxsWHrG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 22B96606A329;
	Wed, 16 Dec 2026 23:30:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JjxsWHrG
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 3C7991F01565;
	Wed, 16 Dec 2026 23:30:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797463835;
	bh=kmrqnzvrGy1kkYWHvmrEndNSe5EwbVpn7tj0Are7IDg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JjxsWHrG/bSmI1W3yrPco1H7NJ5SFpKnSwcGCTiuolsm9KIA1XHv/S5HvkvgvFTp4
	 zUBR2kOUMvwPyYBtYzxi+g+5oxoCalXx5ODfwuwGTULo7Fk5l4tfJCGGTdQj0sVyrt
	 ASTJiDu5bRP6miqnxZr0YgQBZ2CDn6J7MS7WZq4pmvDEuuN190/e4qwOoBOu4ttF+o
	 IfYW1cmu19vGB76ypPrnAsI92gkFTX3I33jTNVHUwhWmSvIJXG4SC+z/D+p1wxyinO
	 pKvNLQA8F4O8fk5tdE3CDpLTpGcP32otRZk9IdEwXL0IAIGPiAU27O5FrBydxOWYlP
	 ij4WwV/iSt2TA==
Date: Thu, 17 Dec 2026 01:30:32 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: linux-crypto@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-hardening@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Ard Biesheuvel <ardb@kernel.org>, David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Jonathan Corbet <corbet@lwn.net>,
	Kees Cook <kees@kernel.org>, Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	sigma star Kernel Team <upstream+dcp@sigma-star.at>,
	Sumit Garg <sumit.garg@kernel.org>
Subject: Re: [PATCH v3 00/37] KEYS: trusted: Embedded TPMKey policy
Message-ID: <ayMfGN4s01V-kPKT@kernel.org>
References: <20261216210111.2704474-1-jarkko@kernel.org>
 <ayMH1ijKU4wlibYo@kernel.org>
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
In-Reply-To: <ayMH1ijKU4wlibYo@kernel.org>

On Wed, Dec 16, 2026 at 11:51:22PM +0200, Jarkko Sakkinen wrote:
> On Wed, Dec 16, 2026 at 11:00:34PM +0200, Jarkko Sakkinen wrote:
> > [4] tpm2-library and tpm2sh
> >     https://github.com/jarkkojs/tpm2-library
>  
> 1. Corrected Git: https://github.com/puavo-org/tpm2-library
> 2. tpm2sh: https://crates.io/crates/tpm2sh
> 3. AppImages for tpm2sh (x86, arm64): https://github.com/puavo-org/tpm2-library/releases/tag/1.4.6

I'll drop tpm2sh 1.2.7 compatibility hack, and the next version
will have only single order. I forgot to remove it. I needed
that for internal needs.

I'll spin off because of this v4, so that we can discuss about
non-ambiguous spec target (and possibly Sashiko issue free but
that is not relevant as issues were minor).

Br, Jarkko
