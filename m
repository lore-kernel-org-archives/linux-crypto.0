Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797487052;
	b=y6qEpbGuDv+WsGxik6GQM9qZ/740NZOuES7Ux0VAr4evRJtl7Xl87PtldOYUPKDw2ird
	 UMHXbbzRKItpA26ZidIwcDdFeorugvGx+gq7OJYhHMOduPXYS+RZth/BNLAN8jPDLNIdQ
	 K4oKTaKLpzHDuLZhJPDyJDlwGNIt8OU3HhApX6qDZ4WztyCOXNtj238dh7aD6XKsbdRk5
	 PGVTaEjgVzZmK6LENDWg/IqiIn1uTOSPV7nlQtGNQIhd57i4KjHwy1noOVyKNMYxamGxV
	 BQTaVGD4ykjXB26F1eCObpsV+SOuMKYMNOdj3c/BDPwXfP1uvLtQQ2Jr6jjRdyJ2Peg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487052;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7Q5MSVkffw4yxSF00z8pAnCZ0FEuLUywwVPNZk6TGI0=;
	b=uFDZEcJFHi0sfsf+vix6DCem0YG4tGQsGtgCw8qfm1vsx1tqSk0OYq6nRbRmsaMtdHh9
	 GjTYOFA6IAmOMSIm4ck536fY2+TkadS2iO/2h++S0YJnIzhAlW2Tty+yFcXAumwYAXn1a
	 mE1ipwd4K6rOpaU7D3oSgr8xjUNw+g47ItedjxjCAiQ+BZ7VyvFfgWN9Uo3HM9aHU3z3W
	 qj9JbCRzozrkaRAH1xZH3QWBAH4BaVqquByrpCtugv3oG4drKKtoWKezG9fBMcOUR0ebJ
	 yu+LAu4B+TmcpXJ8G5ZvVmKaMC0kKTHtTbgmjsyZVsLhtZsQtfekT5bhVg74ko3HSfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUPwacMe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 524F2606A31D;
	Thu, 17 Dec 2026 05:57:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUPwacMe
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 816CA1F00936;
	Thu, 17 Dec 2026 05:57:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797487052;
	bh=7Q5MSVkffw4yxSF00z8pAnCZ0FEuLUywwVPNZk6TGI0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YUPwacMe9v1E0WTqxUrI03lhY6DslOyemCJ0Y9e1N57xCoVuaXu4cwB5NIJaFVuB5
	 fDgqVB7Rz+/IeWldn7CltuYTFIi/5nIkoiD4TUcNakFi+ja4Rdd4e4AvOmYE5o+nV/
	 FzAuAO9+pvoBMJYyijfk5YKsjoIV5V/7amZR+SRnGZeZ8CNzAEMgRjC17h+tPzewSw
	 ihqKTaRc3/3V6hOXkgIoDmG59ZUCXh3YzOSq5IjPritVjQFo3tNMiVSxv1JslTlF4z
	 Mwnx83WwerUUbt49BWdY799pdszeYvkG9fA+W0vaPLcN7RBPYsN9orgWYcoKtFjswY
	 NOoCElRM/MLrw==
Date: Thu, 17 Dec 2026 07:57:28 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>,
	linux-crypto@vger.kernel.org, linux-doc@vger.kernel.org,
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
Subject: Re: [PATCH v4 37/37] selftests: trusted-keys: Exercise TPMKey
 policies and key recovery
Message-ID: <ayN5yBOdiMQcgh_x@kernel.org>
References: <20261217000802.3450604-1-jarkko@kernel.org>
 <20261217000802.3450604-38-jarkko@kernel.org>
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
In-Reply-To: <20261217000802.3450604-38-jarkko@kernel.org>

On Thu, Dec 17, 2026 at 02:08:02AM +0200, Jarkko Sakkinen wrote:
> From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> 
> The TPM2 selftests do not exercise TPMKey policies through trusted keys.
> Test hierarchy parents, PolicyAuthValue, PolicyAuthorize and PolicyOR.
> Verify that recovered keys unlock dm-crypt volumes and restore EVM keys.
> 
> For modular trusted keys, also test recovery after reloading trusted.ko
> and rebinding the TPM driver.
> 
> Link: https://lore.kernel.org/r/20261214021420.1799762-1-jarkko@kernel.org/
> Link: https://lore.kernel.org/r/f93c6958f38149d82a46a205e94842cd69209dac.camel@HansenPartnership.com/
> Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

OK, so this could be whole a lot simpler if written in bash. I was just
in mindset that I could not use tpm2sh command in it, and this is why
the somewhat large C based kselftest.

If that is fine, I could do that, and this would become much more useful
for review purposes. It would of course have `command -v tpm2sh` as the
skip-gate.

This is something I wanted to do but somehow ended up into this odd
conclusion that I now regret.

I mean this is whole a lot more digestable and easier to cross-check:

	id=$(tpm2sh load 40000001 --kernel volume -I volume.pem)
	trap 'keyctl unlink "$id" @u' EXIT
	sectors=$(blockdev --getsz /dev/vdc)
	dmsetup create data --table \
	        "0 $sectors crypt aes-xts-plain64 :64:trusted:volume 0 /dev/vdc"

	# ...

Br, Jarkko
