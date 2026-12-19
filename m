Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797648304;
	b=Di5KrNSYGsf0+N3nlVVlOOxJs/B9Hhqykhtev+561RrT1uh+KYnfyugxUslb+IIGplnl
	 dffzrrvyRRfrOkz1FWaNibT2dPrYFNr4MY/c+MBB6ivUAUQQ8EVN0R3Davjlc/+azI6cN
	 ZAHVzcTshtCrSS/1PAzC4ULMNPLKoyS+4feo5Fjlx3pJHhAyx1tXaBEKWCJKfzGMtrTX+
	 geuT0J+1kj7uS0Llgwz+uPvyz3sN3gFFRyi2m53G+8gXilPLQceUwy0m0wWfrDdtPDWrC
	 /1YhIa7VQkuNdyBny8K8WgUBO5ik8BHz5fEcNDZNjipCiXfQiBDXSc6SSI1seQ3NpVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797648304;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hJtf2s+gcYMVATU7Q5u04YUpr/oQAZ3UQ2EZnYv+thA=;
	b=ni2zz+bNyUQL7XtB9PG1kpznpNmbEWHGaT8mYlUjNSisL3Gq4z+mHv+FVKX3SwChxiT1
	 gHngGT3yLGd4wZrKkhC93cqjNN+EbpyjDeVrP6dHlssauZ5vrT2vmqiJsbA5fFz25SWYj
	 zjTHae2x4xyASi/8ewTaY27TqdtE0tELZaFpV3PwXY9tGVC3LZvhreAvzsd+OuI1djHJg
	 VX4jxLfTkB+/R6mpKFugmj2Y3VVZMouP91KApCagghvGaYvEqeKf1pK3iPNIqkbetSxGV
	 Rm4USxYQmfyZ1iiYWqWRj/x34ucMknrOfihx8W18nYceDw7Z3DOQQO+mOn4A4o+rSaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8+nOYTK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2BDC6606A32E;
	Sat, 19 Dec 2026 02:45:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8+nOYTK
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7CAD61F000D9;
	Sat, 19 Dec 2026 02:45:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797648304;
	bh=hJtf2s+gcYMVATU7Q5u04YUpr/oQAZ3UQ2EZnYv+thA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=b8+nOYTKAK/JkzjfhxcEDf3kqRKVgwe7EBs//dhDWxbbxjY3w4+lj112Ovhp4wavZ
	 cIzzLglcFdFyYa3b9rn2CsLIq+IyeH38wSJb7MRuwXtI1iPfFgu3MI/gBS19S1JAJu
	 eBhQvgig48inZds3fS3yDJps/u83rHhtQuHUP6mDHx0Eiirs05NHwt5EKgCmuhFmBw
	 tqX7XOKaS1DMUXfuAkzB2Gx/a/pCN+Hs1eHTNqP+AgKRFvAetGOxqyEN2X0CWdoiMm
	 iKOOsBcHaFMTdthyU+xQfUfIreccVQPBoHhb4Yz4OWrd7LYzi81JhRLRr6XPEIANxf
	 ZwqcBPbQBwxWw==
Date: Sat, 19 Dec 2026 04:45:00 +0200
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
	Hannes Reinecke <hare@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Jonathan Corbet <corbet@lwn.net>,
	Kees Cook <kees@kernel.org>, Matthew Garrett <matthewg@nvidia.com>,
	Mimi Zohar <zohar@linux.ibm.com>, Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sumit Garg <sumit.garg@kernel.org>
Subject: Re: [PATCH v5 00/38] KEYS: trusted: Embedded TPMKey policy
Message-ID: <ayXvrMMxuND785Ti@kernel.org>
References: <20261217235106.2732079-1-jarkko@kernel.org>
 <ayVjrI4vl73ewgq8@kernel.org>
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
In-Reply-To: <ayVjrI4vl73ewgq8@kernel.org>

On Fri, Dec 18, 2026 at 06:47:40PM +0200, Jarkko Sakkinen wrote:
> On Fri, Dec 18, 2026 at 01:50:28AM +0200, Jarkko Sakkinen wrote:
> > OVERVIEW
> > ========
> > ...
> 
> All the Sashiko issues have been fixed and overall things are more
> polished but nothing really outstanding that would shift the big
> picture.

I'll split this into two parts: the driver improvements part and the
integrity part:

- The driver part will start from v1.
- The integrity part will hold and continue from v6 after the driver
  part has been completed.

Br, Jarkko
