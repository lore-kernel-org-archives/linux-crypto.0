Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466225;
	b=G84lO2ud2+fFITdY0sCqoR920Tg0TDDPRieHFqQCcYhJhab8XSFtdQLe4BslR5fpgz54
	 B8b3nV0rBHlhaTobc33WJilSEqHthTQicRJf/b94vOtuYyu0UmPZYvdHQrh/fWpM9cInA
	 LC/1MqGBnYA5FI4ASCNIipPHeHoLwXI462QmKAOALTeahxbtP8YM4TCGamWqGWoSjaGgM
	 uFkfMvxqeLk+stAZ2PUePcOLRqZU6EeAw7eB7dB4TkmIS3SKDlGGpqV1HJN2RFDOnYbWQ
	 LxBWH4VDvrTjbSX5AQjqvch3SAoEV6+yF9QiDxEHyNKBscd7tpIOV5rTtCG0ZaWFfyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466225;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lBC34GtKD3/AuaahSArQ6XBhBSYhmppAXH9OInUgsmE=;
	b=2WuPQdJBYsSBDjs/hyqh/md10Ix1nIAwVI1+1k9t4ynlVsdgPhTCOKKSov89QNkdDDFN
	 6ua9o7FIZSOqVBLTWrhQAzclyVfeEpwC4htIpzyA4p3DuxQvdsceI8TWhYuJFKa50pTDk
	 IT5fR5XMyKvCizmSr/gpOAyCF3oBQuYb3N8R6/uR0q8mdt6swhy8QEG0B5iK6CpfwHb+x
	 QRPP5yeJBtjyxdnSBdWwltMNGWifGYKFwx/tJIvmFoIyJoCy6+qlao+cfAsEP1Iq2TQPU
	 2TAnDBgms8IEY6kGxtmedSJY8GIX6xaKhaP7/aAkb0wnnnocf1t1eg7qFPVf6JKZUnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dD+4MPHg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1F3F8606A6AE;
	Thu, 17 Dec 2026 00:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dD+4MPHg
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E02211F01564;
	Thu, 17 Dec 2026 00:10:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466224;
	bh=lBC34GtKD3/AuaahSArQ6XBhBSYhmppAXH9OInUgsmE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dD+4MPHgQFkrmD7bM28JaA1qN3twQfpCfU3egoJ5rYOJPFRGOq+MEgt9iiBwkJA++
	 nQogrjxo0ONcJJNqepu2oG+I8s2ecimHQdu+6p0TMn+X+7UVfIzeOHXjqGsgX1/V7/
	 4Agkw8qiQpJ5IPZRCEm6Zf0sAn4k0WAgtEGgdZIQedI+4GG6H5fQwo88bha6HoFNrf
	 9HltrSv2A+NVAcinZTKmA8uBF4+nHsWZuqrhb2sIYDct0Cb6PEidhRQa3LvScA9FyU
	 vPtVmvz7CNO43VAZKW7UJzXE+xj+IIvw1IoB004R5o8pMdOQ3cod27+pVeLUIF7qnY
	 6IfiQHQQP3BhA==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>,
	Jarkko Sakkinen <jarkko@kernel.org>,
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
Subject: [PATCH v4 35/37] docs: trusted-encrypted: Document TPMKey fields and hierarchy parents
Date: Thu, 17 Dec 2026 02:08:00 +0200
Message-ID: <20261217000802.3450604-36-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217000802.3450604-1-jarkko@kernel.org>
References: <20261217000802.3450604-1-jarkko@kernel.org>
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

The TPM usage examples assume a persistent parent. Show how to seal and
reload a key under the owner hierarchy instead. List the optional TPMKey
fields, authorization requirements and unsupported forms.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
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

