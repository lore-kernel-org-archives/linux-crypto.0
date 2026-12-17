Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551618;
	b=JHc3DKhVLPa/NE20G8AKe68jg0S9LT1zS1oiDZBnGOGOvRg45ozdTvTM9xfmXQ8dqafY
	 +L+7seIfWwpbsaU0TmXzdNYzUOhSUzYs423Y/IVvFjzMhRvCSTcadnV7yElPGho1WzQ9q
	 lIzsmMxUoLhXdVgjUlMGZscgtEuqfsP6R3vgGarrOe5H4gN6UVGi/dsVmGRx05mK4E4QZ
	 9hOMuAoZgMAu1MM6+F287wfTytdS8FAywiH64hELQ8t+kxhJp6nkeFndS/alF4Z8Mkrx6
	 AK29eFnHSbjU1Iqp6Be5doIkMYYNSkCqbBjZJhIDkfdAHS5+9DcMzGfRx0t9Gnalb9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551618;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DTjkJL43V17FIXNL47NjSI33HiISYU+y1poqc3m928E=;
	b=yVBoKtpI6BmOL9XxNnx0UQjhcCNXJR4sKhOW0m64WNF9xe3EkikVRG/FD52WgVmPWBMj
	 u/yZ49enrEnK0adAYXz7flYWHIhJ6wTF9Q6HHcDhMlxilZWK/QEffLAegjfmVRfVW1MxO
	 FHPDCYIx8ZEAMctz1ljQSvSUAllEP3cjmCT8XgzBpW7zYBtCkvHMEOIds7eadJQH/GqpF
	 kh3Y4lNrw/1U4GEcAuZvFRCEXqvkAMCd7vo233OhPImjrFMLNb/7tlNt61+YM9pBzIGik
	 1r8IODtZHmvlEnMMCNz4vYr9jSW1f3QJcQmq2/GW7S5jBhI39A5egcv64we9C5k6uJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPDFi+oV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3063F606A33B;
	Thu, 17 Dec 2026 23:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPDFi+oV
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1AB0A1F000DE;
	Thu, 17 Dec 2026 23:53:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551617;
	bh=DTjkJL43V17FIXNL47NjSI33HiISYU+y1poqc3m928E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KPDFi+oVKDTudFKitCa+5sGzpD3i4DWIt7IwjOTIVCf0hNczy6nK8hyvJ1Uu8TJwt
	 xDYuHRHuz0E8IlY6ExgN4WrYPAo/v6CegMt5DI9kY35Rhfn6bL/XpLHteBBPRe2Vrb
	 2pr6v+UK3c47lfXLn5aTyrdkHVScUSNxmoV9CRB4GqvDLgQhsM4pd02Z2P3vtJTMrn
	 l2W/CdjuYoaICdZI8g/tplaXPcThKstw7W6HgPnrIs8YMTwlw2saKEehfngRNPSn5u
	 LyXaSz8EOi/8RHb9oEWpr12rdvgM1yxCkYRM2pId/YeqG2Rf02YxsGORk5kDcpTMcU
	 uSt5957gjfa8A==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Ard Biesheuvel <ardb@kernel.org>,
	David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Hannes Reinecke <hare@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Kees Cook <kees@kernel.org>,
	Matthew Garrett <matthewg@nvidia.com>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH v5 37/38] docs: trusted-encrypted: Describe embedded TPMKey policies
Date: Fri, 18 Dec 2026 01:51:05 +0200
Message-ID: <20261217235106.2732079-38-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217235106.2732079-1-jarkko@kernel.org>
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
Content-Transfer-Encoding: 8bit

From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

Show the command encodings and replay order for embedded policies. Contrast
fixed PolicyOR branches with signed PolicyAuthorize entries and explain the
restrictions on external sessions and key updates.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 .../security/keys/trusted-encrypted.rst       | 92 +++++++++++++++++++
 1 file changed, 92 insertions(+)

diff --git a/Documentation/security/keys/trusted-encrypted.rst b/Documentation/security/keys/trusted-encrypted.rst
index e54a57f5ad09..05a08d64ee77 100644
--- a/Documentation/security/keys/trusted-encrypted.rst
+++ b/Documentation/security/keys/trusted-encrypted.rst
@@ -599,6 +599,98 @@ not create RSA primaries (``rsaParent``) or import keys (``secret``).
 ``pubkey`` and ``privkey`` contain the complete marshalled ``TPM2B_PUBLIC``
 and ``TPM2B_PRIVATE``, respectively, including each two-byte size field.
 
+Embedded policies
+~~~~~~~~~~~~~~~~~
+
+The kernel replays a nonempty ``policy`` without a userspace session.
+It treats empty top-level ``policy`` and ``authPolicy`` sequences as absent.
+Before contacting the TPM, it checks the policy digest against the public
+area using the object's name algorithm (SHA-1, SHA-256, SHA-384 or SHA-512),
+independently of the PCR banks.
+
+The blob may contain up to 2048 bytes and 24 commands across ``policy``
+and all ``authPolicy`` entries. If ``policy`` is nonempty, do not pass
+``policyhandle=`` or use ``keyctl update``.
+
+Each command in ``policy`` has this form::
+
+    TPMPolicy ::= SEQUENCE {
+        commandCode	[0] EXPLICIT INTEGER
+        commandPolicy	[1] EXPLICIT OCTET STRING
+    }
+
+``commandPolicy`` omits the TPM header and session handle. The following
+examples use ``||`` for concatenation::
+
+    PolicyPCR           PCR selection || digest without size
+    PolicyAuthValue     no parameters
+    PolicyCommandCode   command code (4 bytes)
+    PolicyLocality      locality (1 byte)
+    PolicyCounterTimer  operand without size || offset (2 bytes) || op (2 bytes)
+    PolicyOR            TPML_DIGEST (2 to 8 digests)
+    PolicyAuthorize     TPM2B_PUBLIC || TPM2B_DIGEST || TPMT_SIGNATURE
+
+For ``PolicyAuthValue``, pass the object's authorization with ``blobauth=``.
+The kernel always uses HMAC authorization in this case. The policy session
+uses the object's Name algorithm, independently of ``tpm.integrity_hash``.
+When ``tpm.integrity_hierarchy`` enables bus protection, the kernel encrypts
+the unseal response even if the policy does not require an authorization
+value. ``PolicyPassword`` requires an external session supplied with
+``policyhandle=``.
+
+Alternative boot states
+~~~~~~~~~~~~~~~~~~~~~~~
+
+To allow alternative paths, start ``policy`` with ``PolicyOR`` or
+``PolicyAuthorize``. Put the common commands after this first command
+and the alternatives in ``authPolicy`` as a sequence of entries::
+
+    TPMAuthPolicy ::= SEQUENCE {
+        name    [0] EXPLICIT UTF8String OPTIONAL
+        policy  [1] EXPLICIT SEQUENCE OF TPMPolicy
+    }
+
+Use ``PolicyOR`` for states known at sealing time. For example, allow
+either of two PCR assertions, then require the same authorization value::
+
+    policy:        PolicyOR (digest 0, digest 1), PolicyAuthValue
+    authPolicy[0]: PolicyPCR (SHA-256 PCR 7)
+    authPolicy[1]: PolicyPCR (SHA-256 PCR 5)
+
+Each digest must match one nonempty entry in list order. Entries may use
+``PolicyPCR`` and ``PolicyCounterTimer``. After a match the kernel sends
+``PolicyOR`` and runs the common suffix (here, ``PolicyAuthValue``).
+
+Use ``PolicyAuthorize`` to approve a new image without resealing the key::
+
+    policy:        PolicyAuthorize (key, ref, TPM_ALG_NULL)
+    authPolicy[0]: PolicyPCR (image A), PolicyAuthorize (key, ref, sigA)
+    authPolicy[1]: PolicyPCR (image B), PolicyAuthorize (key, ref, sigB)
+
+Each entry must end with the same signing key and ``policyRef`` as the
+main policy. Before that, it may use ``PolicyPCR``, ``PolicyCounterTimer``
+and ``PolicyCommandCode``. The kernel skips a signed entry if its
+``PolicyCommandCode`` restricts it to a command other than ``TPM2_Unseal``.
+
+Sign ``policyDigest || policyRef`` without the size fields, using RSASSA,
+RSA-PSS or ECDSA and the signing key's name algorithm. Removing an entry
+does not revoke a signed policy.
+
+For both forms, the kernel tries entries in file order. It restarts the
+session on a PCR, counter/timer or signature mismatch and runs the common
+suffix only after the TPM authorizes an entry.
+
+For example, with tpm2sh 1.5.1 and an EC private key in ``signer.pem``,
+seal a key under the owner hierarchy and load it into the kernel keyring::
+
+    tpm2sh seal 40000001 sha384 -I volume.key -O signed.pem \
+        --policy 'sha256:signer.pem:pcr(sha256:7,11)' --policy 'cc(unseal)'
+    tpm2sh load 40000001 --kernel volume -I signed.pem
+
+The signed branch binds PCRs 7 and 11 in the SHA-256 bank. SHA-256 also
+identifies the signer, while SHA-384 hashes the policy. The common suffix
+restricts all approved branches to ``TPM2_Unseal``.
+
 DCP Blob Format
 ---------------
 
-- 
2.47.3

