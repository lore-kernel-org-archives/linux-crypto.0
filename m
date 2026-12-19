Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797694214;
	b=33SPuIJzAgTIp3ebBf66m9Tsy5A3FlXROzjLW2IfqL8vVTnS9R4C07ySaG4ecbhgQSGK
	 d4kqXBE3WmsLDf3mlApk0DvPMSZgtHTrUDn1W2hbib2T7Q2DGxvUACtMfwSUWEgxLD5Ci
	 0POdXHUOOTA+qS31nsYpddwIr3x+YLrZRzzEhJaASoL4ySKEAkaf9Zx+ik2ZLMG7KnFI8
	 Opk5si3RXWloCId5g2XeZJG4UR1svT/QSV19jbyBsERwwJe/nDMNYDceL2FUmOoCsUtjk
	 Wvwihp8R3Tak214ML6gMAeFmeaUVJVJXzrshvlUoqvlY92yYCj8JZ0wc88n57ZvtArA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797694214;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DAPQmEtpj5CDMZwAIANTuRfD0i659eI+HrhIVYDw364=;
	b=D+mQCVOOFqK1MtkmPzdM92eyoGyimb+e2GfKdcXtIjp38OdddkEIsMJY1b9jpLG9IhdD
	 9lnqpu0+Zv00ne68ir4g6oIZrVo+DgNV/CrJNnhODOgRXRctfavNpOsKbeSplh5Yz1tWP
	 pCh3xVZIihAfDu7HmS9bKV04NMwHluPhI0Q3AAsJeSXE0sESZ/X5dqwxly3q0gW9y8nBL
	 FGToqZzeg0hoXseuWLJqBAqj/ZH1usbaeSFvSU4Z8t/xiM+AB4Sm3znIoW0tFPk/mnNBm
	 KUmYrcOWBkw7fW2ZymzaVcCJ9rFmNwzGpTT+4igw0FbvXVqMxt+nJ9xHwXGwfNE47RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hTZsc4oK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E0C88606A32F;
	Sat, 19 Dec 2026 15:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hTZsc4oK
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D24931F000D9;
	Sat, 19 Dec 2026 15:30:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797694213;
	bh=DAPQmEtpj5CDMZwAIANTuRfD0i659eI+HrhIVYDw364=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hTZsc4oKx8IjTOQE03QCS+DEEuKI6+mIaLYmYsIh8vrGwWyCBGPOz/rKRFbgq9Xyl
	 2a844t5euO8rPcDYUw0B61r7x1qIRC7OkDFK1179LHPBOObB6XsUmbIBg5bRCJvy3I
	 dd5+cBPYDPflUmzcvNKpiK318vn3avtj0yMfdB/MqJWqcRZIYTjW1hJg9P3JgyQ5x3
	 vaTXuUnhKflGOqE/ogMCWqHLaYqRdq+9FsKg0DKCtIPHZaUHeqm+P1xjnvbFAv2c6T
	 XJ6qKq+Q/d8pDjxx6qmbRe0CGxgmDl/H0KcrPn1T6oipXKrS3HMQFvInwLQzjF0xw/
	 47gb5o8J1+n7g==
Date: Sat, 19 Dec 2026 12:42:12 +0200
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
Message-ID: <ayZfhD86HpQaLfTU@kernel.org>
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

tpm2sh v1.7.3 has experimental Remote Attestation subcommands, which
are still experimental and I might do incompatible cli changes to
them even between patchlevel versions.

E.g., here's an attestation client and server in bash and socat:

	#!/usr/bin/env bash
	set -euo pipefail
	umask 077

	ca=$(realpath -e -- "${1:?usage: bash attest.sh CA_DIR BASELINE [EVENT_LOG]}")
	baseline=$(realpath -e -- "${2:?trusted PCR baseline required}")
	log=/sys/kernel/security/tpm0/binary_bios_measurements
	log=$(realpath -e -- "${3:-$log}")
	tmp=$(mktemp -d)
	port=23230
	pcrs=sha256:0,2,7
	trap 'if [[ -n ${pid:-} ]]; then kill "$pid" 2>/dev/null || :; fi
	      rm -rf -- "$tmp"' EXIT
	mkdir -- "$tmp/client" "$tmp/server"

	send() { base64 -w0 -- "$1"; printf '\n'; }
	recv() {
	    local line
	    IFS= read -r -t 90 -n 8388609 line
	    [[ -n $line && ${#line} -le 8388608 ]]
	    printf '%s' "$line" | base64 -d > "$1"
	}
	reject() { printf 'REJECT\n'; exit 1; }

	server() {
	    cd -- "$tmp/server"
	    local nonce
	    recv enrollment.pem
	    tpm2sh challenge enrollment.pem --ca "$ca" --offline \
		--secret expected.bin -O challenge.bin >&2 || reject
	    send challenge.bin
	    recv response.bin
	    cmp -s expected.bin response.bin || reject
	    rm -- expected.bin response.bin challenge.bin

	    nonce=$(openssl rand -hex 32)
	    printf '%s %s\n' "$nonce" "$pcrs"
	    recv quote.bin
	    recv boot.log
	    tpm2sh verify enrollment.pem --nonce "$nonce" --baseline "$baseline" \
		--event-log boot.log -I quote.bin >&2 || reject
	    printf 'OK\n'
	}

	client() {
	    cd -- "$tmp/client"
	    export TPM2SH_VTPM="$PWD/cache"
	    local ek ak nonce selection verdict
	    ek=$(tpm2sh create-primary --ek rsa-2048:sha256)
	    tpm2sh create "$ek" ecc-nist-p256:sha256:ecdsa -O ak.tpm \
		--enrollment enrollment.pem >&2
	    ak=$(tpm2sh load "$ek" -I ak.tpm)
	    send enrollment.pem
	    recv challenge.bin
	    tpm2sh activate "$ak" -I challenge.bin -O response.bin >&2
	    send response.bin
	    rm -- response.bin challenge.bin

	    read -r -t 90 -n 128 nonce selection
	    [[ $nonce =~ ^[0-9a-f]{64}$ && $selection == "$pcrs" ]]
	    cp -- "$log" boot.log
	    tpm2sh quote "$ak" --nonce "$nonce" --pcrs "$selection" -O quote.bin >&2
	    send quote.bin
	    send boot.log
	    IFS= read -r -t 90 -n 16 verdict
	    [[ $verdict == OK ]]
	    printf 'Attestation accepted\n' >&2
	}

	export ca baseline log tmp pcrs
	export -f send recv reject server client
	socat "TCP4-LISTEN:$port,bind=127.0.0.1" \
	    'EXEC:bash -euo pipefail -c server,nofork' &
	pid=$!
	socat "TCP4:127.0.0.1:$port,retry=20,interval=0.1,connect-timeout=1" \
	    'EXEC:bash -euo pipefail -c client,nofork'
	wait "$pid"
	unset pid

Br, Jarkko
