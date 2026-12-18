Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600930;
	b=2wm2QGApO3VMWw65afswjwfvDlz/KuqKuu9wMpK+WXYg/8tWprMF/OxQ5RzeFjj8aFyX
	 ubk4sDxIPUmrNMF0at2uKdmOMxTZJd2ouigRwHI5+/RCgYGD3IUXrXu0t58Vh/0iQlyaR
	 0+n15Ml7XdWDtOzwZpNiCq4ipqqb7cow5nXpbxMFhhgQ8SHG5kkKH8KSnMarDXl0mJ58T
	 JKocKoES6W1JltmeOXe+vmmnJfUqrcXW+SBMrnmyaSfe0xiOV5Iy7YWzKWdPqYIbx7I9G
	 a5LHJl77b0k+9DjPFeMsiik7D771uOT/nPAHb8g83kSysBibPD1+GlM+d0hzKTuKTXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600930;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bxsyIWx711yrElUR3uSXkwDRGJi+u6bq4snf82L1/Co=;
	b=leVzV2J3tqaEYlBK6k6XSIvDIA3L+H6b4zF/hnXMin2JRHyLTMaYiI0X4zyjWgqQGG1o
	 Ykk9kUDi7YauVvS/3PeQ/UczAhcOaZh3mA5jRw3/8zeO4uKmpwL2GVaQ0WhsRA7/v/YEP
	 M56kB+QZSX3IPfb+jDJvKRnTuAmv0AOVc4S38l6VfzQhHivSkVdS2E+W7cfP4ZxYSSwKL
	 WyT9uIZ5ODIN5mCEZ49D7rQSbdsI9vcpSbJgzdOXlkRlEbJu3DcQXAzaLxVNlwkOBeq+f
	 V7n/soVUz4OBqs6dHxesmnZj17gylXYlqsxo4Rc7GGgCx5d2aDbBgYsh/EJGGSqvU3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kfN/EvpH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 23625606A32E;
	Fri, 18 Dec 2026 13:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kfN/EvpH
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 306881F000DB;
	Fri, 18 Dec 2026 13:35:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797600929;
	bh=bxsyIWx711yrElUR3uSXkwDRGJi+u6bq4snf82L1/Co=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kfN/EvpHP5eqy3BANV/EPmWXqyOJ5Tf/mLB4OTX88YsjLT7fEjmpDS7mQiRcF/FzN
	 Vix7N7NoXt+jCy0vi5WHATagHL1rTVZPp/3zEe8oyUGR8VFCrTBeFa3xN8CQ1nA/Y8
	 VMxPWfdgJWIrOySNP/Gbag2cRZF3ccMvJJcFbqDB+LlJnp4b2jkB0TxgmS6Or8ZIGM
	 9Lmsyc9QUESZYMRwjlx8OU9lrQaH3t7gwhH7yeQDp2fCYE7fcUspFqxOtw8RALCYaF
	 z9CKhCVMhkvvKZo+UA/O7cQ9JDYPRc/tFbFy1ZKki3jH/K0/CdCnpFQ/kE7363IlW9
	 J5EckOml1Uscw==
Date: Fri, 18 Dec 2026 15:35:26 +0200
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
	Sumit Garg <sumit.garg@kernel.org>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: Re: [PATCH v5 38/38] selftests: trusted-keys: Exercise TPMKey
 policies and key recovery
Message-ID: <ayU2nrbXkE-ekUjh@kernel.org>
References: <20261217235106.2732079-1-jarkko@kernel.org>
 <20261217235106.2732079-39-jarkko@kernel.org>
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
In-Reply-To: <20261217235106.2732079-39-jarkko@kernel.org>

On Fri, Dec 18, 2026 at 01:51:06AM +0200, Jarkko Sakkinen wrote:
> From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> 
> The TPM2 command tests bypass the trusted key type. Use tpm2sh 1.5.1 and
> OpenSSL to create TPMKey files and load them through keyctl. Check that
> the recovered key decrypts a dm-crypt volume. For example, run the
> SHA-384 PolicyOR recovery case with an empty owner authorization:
> 
>   TRUSTED_KEYS_EMPTY_OWNER=1 ./validate.sh -t 0x09
> 
> Link: https://lore.kernel.org/r/20261214021420.1799762-1-jarkko@kernel.org/
> Link: https://lore.kernel.org/r/f93c6958f38149d82a46a205e94842cd69209dac.camel@HansenPartnership.com/
> Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

Test pass now with or without TCG_TPM2_HMAC using two TPM emulators:

1. swtpm
2. https://github.com/puavo-org/tpm2-library/releases/tag/1.6.1

I also thought that it is good to provide a shim layer for TPM2
appearing things (TSS's, CoCo enclaves, ...), so I decoupled the
life-cycle surface:

	https://docs.rs/tpm2-service/1.6.1/tpm2_service/

I.e. I want to keep exactly the tool under GPLv2 but all the enablers to
implemented e.g., software TPMs are with MIT/Apache (tpm2-crypto,
tpm2-vtpm, the previous tpm2-service, ...).

Since there was Windows support contributed recently, I thought I need a
HAL just in case.

Despite all this complexity:

$ tokei
===============================================================================
 Language            Files        Lines         Code     Comments       Blanks
===============================================================================
 Makefile                2           85           58            6           21
 Shell                   8          712          591           34           87
 Plain Text              1          952            0          627          325
 TOML                    9          228          208            0           20
-------------------------------------------------------------------------------
 Markdown                9         1076            0          788          288
 |- BASH                 1            3            3            0            0
 |- PowerShell           1            8            8            0            0
 |- Rust                 7          116          105            0           11
 (Total)                           1203          116          788          299
-------------------------------------------------------------------------------
 Rust                   97        28389        24959          401         3029
 |- Markdown            75         2541            0         2001          540
 (Total)                          30930        24959         2402         3569
===============================================================================
 Total                 126        31442        25816         1856         3770
===============================================================================

It's the macro DSL for the protocol that compresses the implementation.

Br, Jarkko
