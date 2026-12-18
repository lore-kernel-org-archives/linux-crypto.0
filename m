Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612464;
	b=giGQF/TyCsweyXP2sVVH1MwiNKXit9F5uqGud+7DCtNM/pQtuQwRldtavZ3lLq0f3O9F
	 MduEfJP6+aKItQcY8zGxTWFSbQAgWKXWfI6REdUcgc3LqJinBmGm7YtDQKvSSCjHDlT1m
	 /l930P1LcQlnpPeGO92hzS9KwoBKMSucyf/G44+Bhwbm51uETgNfrQ/n8GGZ4sM0pwoqL
	 0ocV1XDwGBpPxxbHd/R8ej5cYPECAcLDCmDUzhdmcq6KfhZviiXN+TtlMPJvzycl1UT4h
	 N/WS47s01uhQ4XtsqWNBvtCgEsjmmbKorVNfWnmyy6Js4hQ5zScszncw4QCHS0GDtsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612464;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2i81HT7MIzK0SFxTlcVN1/gu9xGbnYKPccga/nbGYQw=;
	b=hhMTvGWDSyWbNH8909IE+6bVF76OIFDOkXlWufk/jlIHNx8VgOO0JxaINQtGw/CNcRFO
	 0qdhdH7OfjsZCxfzBeZCyoeAKQTp2ajaJgE52GnfC49gFPNMr9Wepx95T4ePOFMyGRp21
	 8PkSuJ17hvvtKMF0EEk/xHSMlw7XmQedur8EqDDWKi6dInz1REM4IiA/Kum+UlNwZNS9x
	 NjOExEVl4OLzRQn/066cPOmYRwwQBRK2YUiERCTiMCX6MwUn0/HvvHosM1uGAlG2jVCkQ
	 KkzJCIgQn9Biwajv4eV9XAviYdYU2QV6dqdABxEn3ad2Fc+bACkguXNtXVcjWwfBg6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f7g7JEhm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2A187606A697;
	Fri, 18 Dec 2026 16:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f7g7JEhm
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 46E9C1F00AE7;
	Fri, 18 Dec 2026 16:47:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612463;
	bh=2i81HT7MIzK0SFxTlcVN1/gu9xGbnYKPccga/nbGYQw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=f7g7JEhml9zbHAxbzU/BsTIrQJplo4dX8MgHd3gk7KGuI2M/+lzTfTySdqw49G/Kw
	 TZ4Lsp4S1Z9g2tNcrAVfG0frSY6EzCOC18nKhbKzU7jkixItneM/PqY5//Mepvazcj
	 pJrHmhdnmG+ahKmDkL/AE5NlUdBrx39eNquy+HFU+pi3j8nO9iYVt8GsmxMt1YZiAF
	 DWePzUNhTREpwN/UT/mW3Sl3B0kWi4JodWpxSYs0U7+SH13nX97LIr86otqWLXzKFS
	 V7UgVqFPEZQP96FUl//c+EK2AosMOsrsu7ztZSSdXE42BWK+0ZzixUG1JAUOldrtnJ
	 CdKI6sUj0Nn2w==
Date: Fri, 18 Dec 2026 18:47:40 +0200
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
Message-ID: <ayVjrI4vl73ewgq8@kernel.org>
References: <20261217235106.2732079-1-jarkko@kernel.org>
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
In-Reply-To: <20261217235106.2732079-1-jarkko@kernel.org>

On Fri, Dec 18, 2026 at 01:50:28AM +0200, Jarkko Sakkinen wrote:
> OVERVIEW
> ========
> ...

All the Sashiko issues have been fixed and overall things are more
polished but nothing really outstanding that would shift the big
picture.

The very latest version is available at:

	https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git/log/?h=tpm2-policy

Have not found any actual bug after sending this so this can be
considered as stable review target.

The latest tpm2sh binaries can be download for Linux and Windows at:

	https://github.com/puavo-org/tpm2-library/releases/tag/1.6.1

tpm2sh:

	mkdir -p /tmp/vtpm
	tpm2sh --vtpm /tmp/vtpm serve --socket /tmp/vtpm/control

QEMU:

	-chardev socket,id=chrtpm,path=/tmp/vtpm/control \
	-tpmdev emulator,id=tpm0,chardev=chrtpm \
	-device tpm-tis,tpmdev=tpm0

Br, Jarkko
