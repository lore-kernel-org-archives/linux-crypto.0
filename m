Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455012;
	b=S+I623a8SdhGWuRm2R8I2Q0kuNIbDvzfGGFGzBcNoaqL/LOMNJN6W5ZKi9jQWqpLVa1u
	 6AVQMxom5DZ8Noc4+NXDvuRGZvi1gdM+fvI4Cd3FR4g1vW4dQl0jfoL7KNRx09OFjSIs7
	 Eqla1ZMlOw/7/kUoLAFlZTe+7fQx+aLq/R/KHHo8Wu08bTyM1PpulhlKLIgtkjGT8tQF/
	 8MYVihpTi/DvfbuQFA39lZZ6VbAWJONa6GL+6p7uC5QY2/K/Ibc/H5Nbo3JAnHeFnglCO
	 GC14jyPiZ7WYCgduEQZUdKUG7k7a/jzlJGiSzFfzjxuW4vxCER3k4ORyeMxbEXcFF+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455012;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cIOcAxnZfT8EToLiQci7jKNc/Z7PYfODRNW0SrD5+OI=;
	b=u9tNvME56T9kxFVQsYKoe4fcGsNG2SiyGjhJtorYXwGnLd6+RxzPWTLzqCwczUkPuHyz
	 9XNbhbVtY4SLF6mX27Ob/qDvy0uSo5VS39iJZVFgJEqlvmjXSptzMqTfXTKEo9KxcLuoI
	 jLxionMWHNIR2t25g5WWHMxcMlVZ5vjKpmu+o4xciRg3JtJVPNe8uEilGfIN59o6/jxnv
	 eRar1q2Ag7/RiCc9ooKc7fYodf1wWCkfJW6SsMNjfikrkPuTV0YKGtxq6OHuSfyBw0m+H
	 UQppPgiZWsFwelGBSmUNPmH339yKUmHN+YMD0//Jcju+3qrerH3dp+BmU/v5xTzQvRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJmLUnNL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 8D4EC606BFE5;
	Wed, 16 Dec 2026 21:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJmLUnNL
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E434E1F00936;
	Wed, 16 Dec 2026 21:03:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455012;
	bh=cIOcAxnZfT8EToLiQci7jKNc/Z7PYfODRNW0SrD5+OI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dJmLUnNLjIzYZLIAEEOBu6eUQsCJR8eerX38/Nqlph7UOEogC1EW99icu69ugjVRs
	 PmWT6BFqlebTTXFXWIeVsYjdZuKBUBgiaSxio9uJ6mOVxdkuqOO0U15PqoKPplTmnY
	 qZZXpNdOUv11MgKYFEgN1irGCfXOwzmVjbCnVaFHV6ErCna4WuTxhq3kNPCsbQ/byg
	 T2xaG+07ajj577QQgr+wa0R575NpUtuGd+CGKFLY5izm/psNdopr2BhimY6m8IFJwl
	 QrSYb1DHUmFTiGJNBVCJSN9uT0VoUwBxBCXcOX1yPKv2/MV9WZyLeOIjgtSuzc5eOu
	 JCuv3sAuju6WQ==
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
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Kees Cook <kees@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	sigma star Kernel Team <upstream+dcp@sigma-star.at>,
	Sumit Garg <sumit.garg@kernel.org>
Subject: [PATCH v3 35/37] docs: trusted-encrypted: Document TPMKey fields and hierarchy parents
Date: Wed, 16 Dec 2026 23:01:09 +0200
Message-ID: <20261216210111.2704474-36-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216210111.2704474-1-jarkko@kernel.org>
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
Content-Transfer-Encoding: 8bit

The TPM usage examples assume a persistent parent. Show how to seal and
reload a key under the owner hierarchy instead. List the optional TPMKey
fields, authorization requirements and unsupported forms.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 .../security/keys/trusted-encrypted.rst       | 29 +++++++++++++------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/Documentation/security/keys/trusted-encrypted.rst b/Documentation/security/keys/trusted-encrypted.rst
index 26b78e6c4679..2dc278c4c988 100644
--- a/Documentation/security/keys/trusted-encrypted.rst
+++ b/Documentation/security/keys/trusted-encrypted.rst
@@ -247,8 +247,8 @@ TPM 1.2: By default, trusted keys are sealed under the SRK, which has the
 default authorization value (20 bytes of 0s).  This can be set at takeownership
 time with the TrouSerS utility: "tpm_takeownership -u -z".
 
-TPM 2.0: The user must first create a storage key and make it persistent, so the
-key is available after reboot. This can be done using the following commands.
+TPM 2.0: Use a hierarchy handle as described in `TPM 2.0 ASN.1 Key Format`_
+or make a storage key persistent so it remains available after reboot.
 
 With the IBM TSS 2 stack::
 
@@ -559,6 +559,11 @@ The TPM 2.0 trusted key backend stores sealed data in a TPMKey structure::
     TPMKey ::= SEQUENCE {
         type		OBJECT IDENTIFIER
         emptyAuth	[0] EXPLICIT BOOLEAN OPTIONAL
+        policy		[1] EXPLICIT SEQUENCE OF TPMPolicy OPTIONAL
+        secret		[2] EXPLICIT OCTET STRING OPTIONAL
+        authPolicy	[3] EXPLICIT SEQUENCE OF TPMAuthPolicy OPTIONAL
+        description	[4] EXPLICIT UTF8String OPTIONAL
+        rsaParent	[5] EXPLICIT BOOLEAN OPTIONAL
         parent		INTEGER
         pubkey		OCTET STRING
         privkey		OCTET STRING
@@ -573,13 +578,19 @@ The ``type`` OID identifies the object::
 Trusted keys accept only sealed data. ``emptyAuth`` tells userspace whether
 it should prompt for a password. The kernel ignores this hint.
 
-parent represents the parent key handle, either in the 0x81 MSO space,
-like 0x81000001 for the RSA primary storage key.  Userspace programmes
-also support specifying the primary handle in the 0x40 MSO space.  If
-this happens the Elliptic Curve variant of the primary key using the
-TCG defined template will be generated on the fly into a volatile
-object and used as the parent.  The current kernel code only supports
-the 0x81 MSO form.
+``parent`` can name an existing storage key (for example, ``0x81000001``)
+or a hierarchy: owner (``0x40000001``), endorsement (``0x4000000b``) or
+platform (``0x4000000c``). For example, to use the owner hierarchy::
+
+    id=$(keyctl add trusted disk "new 32 keyhandle=40000001" @s)
+    blob=$(keyctl print "$id")
+    keyctl unlink "$id" @s
+    keyctl add trusted disk "load $blob" @s
+
+Hierarchy parents require ``CAP_SYS_ADMIN`` and empty hierarchy and parent
+authorization. The kernel creates a transient ECC P-256 storage primary
+from the TCG H-2 template and flushes it after use. It does not create
+RSA primaries (``rsaParent``) or import keys (``secret``).
 
 ``pubkey`` and ``privkey`` contain the complete marshalled ``TPM2B_PUBLIC``
 and ``TPM2B_PRIVATE``, respectively, including each two-byte size field.
-- 
2.47.3

