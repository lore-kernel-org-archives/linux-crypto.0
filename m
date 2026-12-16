Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457882;
	b=WzAjgxaklcgeTG1fL83Tw62AW7hLronoq0QRq0CMa0Zn8AHeskRSeFMXyWWDMyD2Kcom
	 Ro5+i2dEchB9YHwl+7dxdRLmdoIuWbvrmnIo8KrV5Aafqu92TZn7v/t3PRFDlP+U62A+T
	 GYgB9I2JTOahy2KPdAWjGkMYSRdswqJ/NyPwUL8mff6iuMwGsbB4/oygta4lpBlefh0CH
	 h+da6/0H5fFE+3D9Hk6yPX4Be75P/X9owcqG1PYlP5lJ9NJHSCssMOFdrO4aa9mju1sP+
	 CDo1jzwm4TFp9ZbQTmt0kP9e77hXky5Pxv94pvX8GzG5gfPJd9vJeAxjPcmYM5dmWIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457882;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qxIdJD43X2OdQ+C7uhSoh0Om8Eti7oE5P5Wr5W6kjdQ=;
	b=vaZZGRbtx1xo54aHulmz3dxHDnkW7IuThNpyjq/7C+uyudWlSmWIXebygirS5JBirOKm
	 r0rNHRYcOvLCpmUaNu8EBkBW4zIP9YjYiyl8mUCxIa9M2yHKlmDK/hHFEQyY/oH5+vJaU
	 gd3SWr2TWMIQ+ksFzt50Cl6x3BnCV33xADuDa+p0DP6Pew+Mac9jkelriVnjti3OoVE58
	 L0CPfAcHWmd4SayHk2cWgxf7bS1zaZyGc2C+5AfoiCt3ZNu9XAsW6mdX/1mNNd3C6K6YX
	 8gZLBuMeWkdVAb3zcUXOKx7elIBYxS7cLpN7OZKwmeRySqk9m0y/M9XSJdcKT+iIaLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HWCExayY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B01B3606A31D;
	Wed, 16 Dec 2026 21:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HWCExayY
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C5AC11F00936;
	Wed, 16 Dec 2026 21:51:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797457882;
	bh=qxIdJD43X2OdQ+C7uhSoh0Om8Eti7oE5P5Wr5W6kjdQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HWCExayYn72DHizpEhAufhqFeCLy5lA7XWHZnKz64COKnucWdyoAHg1xHU0RvaX0U
	 pBwd4Ob01Ucfua92HED9L8TGGpZ7DJ32o7ij8ad2lnCtrxM0Qv9vZK7kHtswC4n1kK
	 ZIJE/apzxwdY8GsvyplrXIqxFWUG1fqeJo9Z+MUPbx0aAchvMGBgtRklMbjlPnSXKY
	 6ZNNHfREJuzfkwEfLVvSNAtygJkTNLc2aLsX360Nop/rJrZ0L/d3/+LVymmXfr+3gc
	 Ge418G+O2hr4JUGH0ptVk4zJtYCtXPBUOLYwtVYoTGWhrUjc8xGh7xaalVvKSYlwnZ
	 NPANLOlI+LJsg==
Date: Wed, 16 Dec 2026 23:51:18 +0200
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
Message-ID: <ayMH1ijKU4wlibYo@kernel.org>
References: <20261216210111.2704474-1-jarkko@kernel.org>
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
In-Reply-To: <20261216210111.2704474-1-jarkko@kernel.org>

On Wed, Dec 16, 2026 at 11:00:34PM +0200, Jarkko Sakkinen wrote:
> [4] tpm2-library and tpm2sh
>     https://github.com/jarkkojs/tpm2-library
 
1. Corrected Git: https://github.com/puavo-org/tpm2-library
2. tpm2sh: https://crates.io/crates/tpm2sh
3. AppImages for tpm2sh (x86, arm64): https://github.com/puavo-org/tpm2-library/releases/tag/1.4.6

Br, Jarkko
